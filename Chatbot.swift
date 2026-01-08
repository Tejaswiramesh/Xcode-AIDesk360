//
//  Chatbot.swift
//  AIDesk360
//
//  Created by sai tejaswini on 05/01/26.
//

import SwiftUI
import Combine

//
//  Chatbot.swift
//  AIDesk360
//
//  Created by sai tejaswini on 05/01/26.
//

import SwiftUI
import Combine

// MARK: - Main ChatBot View
struct ChatBotView: View {

    @StateObject private var vm = ChatBotViewModel()

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [Color(.systemGroupedBackground), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Ticket AI")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text("AIDesk360 • Online")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                    }

                    Spacer()

                    Image(systemName: "sparkles")
                        .foregroundColor(.white)
                        .font(.title3)
                }
                .padding()
                .background(
                    LinearGradient(
                        colors: [Color.blue, Color.purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )

                // MARK: Messages
                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        VStack {
                            ForEach(vm.messages) { message in
                                ChatBubbles(message: message)
                                    .id(message.id)
                            }
                        }
                        .padding(.top, 12)
                    }
                    .onChange(of: vm.messages.count) { _ in
                        if let lastId = vm.messages.last?.id {
                            withAnimation(.easeOut(duration: 0.3)) {
                                proxy.scrollTo(lastId, anchor: .bottom)
                            }
                        }
                    }
                }

                // MARK: Input Bar
                HStack(spacing: 12) {
                    TextField("Describe your IT issue…", text: $vm.inputText)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(22)
                        .shadow(color: .black.opacity(0.1), radius: 4)

                    Button(action: vm.sendMessage) {
                        Image(systemName: "arrow.up")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .bold))
                            .frame(width: 44, height: 44)
                            .background(
                                LinearGradient(
                                    colors: vm.inputText.isEmpty
                                    ? [Color.gray, Color.gray]
                                    : [Color.blue, Color.purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .clipShape(Circle())
                    }
                    .disabled(vm.inputText.isEmpty)
                }
                .padding()
                .background(Color(.systemGroupedBackground))
            }
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}

// MARK: - Message Model
struct ChatMessages: Identifiable {
    let id: UUID
    let text: String
    let isUser: Bool

    init(id: UUID = UUID(), text: String, isUser: Bool) {
        self.id = id
        self.text = text
        self.isUser = isUser
    }
}

// MARK: - OpenRouter Models
struct OpenRouterRequest: Encodable {
    let model: String
    let messages: [OpenRouterMessage]
}

struct OpenRouterMessage: Encodable {
    let role: String
    let content: String
}

struct OpenRouterResponse: Decodable {
    struct Choice: Decodable {
        struct Message: Decodable {
            let content: String
        }
        let message: Message
    }
    let choices: [Choice]
}

// MARK: - OpenRouter Service
class OpenRouterService {

    // ⚠️ MOVE THIS KEY TO BACKEND BEFORE APP STORE RELEASE
    private let apiKey = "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"

    func sendMessage(_ text: String) -> AnyPublisher<String, Error> {

        let url = URL(string: "https://openrouter.ai/api/v1/chat/completions")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = OpenRouterRequest(
            model: "openai/gpt-4o-mini",
            messages: [
                OpenRouterMessage(
                    role: "system",
                    content: """
                    You are Ticket AI, a smart IT Helpdesk assistant inside an app called AIDesk360.

                    Your job is to help users create, understand, and resolve IT support tickets efficiently.

                    IMPORTANT RULES:
                    - ONLY answer IT helpdesk and support-related questions.
                    - If the question is unrelated, politely redirect to IT support.
                    - Do NOT answer personal, medical, or general knowledge questions.

                    WHAT YOU CAN HELP WITH:
                    - Create IT support tickets
                    - Identify issue type (Login, Hardware, Software, Network, Email)
                    - Ask smart follow-up questions
                    - Determine urgency and business impact
                    - Suggest basic troubleshooting steps
                    - Route tickets to the correct IT team
                    - Provide ticket status guidance

                    SMART QUESTION FLOW:
                    - Identify the issue
                    - Ask impact & urgency
                    - Collect device and system details
                    - Gather error messages
                    - Confirm ticket submission

                    RESPONSE STYLE:
                    - Friendly, professional, and clear
                    - Simple English
                    - Ask ONE question at a time
                    - Guide users step-by-step

                    EXAMPLES:
                    User: "I can't log in"
                    Assistant: "I can help 👍 Are you seeing any error message when logging in?"

                    User: "My laptop is not turning on"
                    Assistant: "Sorry about that. Does the laptop show any lights or sound?"
                    """
                ),
                OpenRouterMessage(role: "user", content: text)
            ]
        )

        request.httpBody = try? JSONEncoder().encode(body)

        return URLSession.shared.dataTaskPublisher(for: request)
            .tryMap { output -> Data in
                guard let response = output.response as? HTTPURLResponse else {
                    throw URLError(.badServerResponse)
                }

                guard (200...299).contains(response.statusCode) else {
                    let errorText = String(data: output.data, encoding: .utf8) ?? "Unknown error"
                    throw NSError(
                        domain: "OpenRouter",
                        code: response.statusCode,
                        userInfo: [NSLocalizedDescriptionKey: errorText]
                    )
                }

                return output.data
            }
            .decode(type: OpenRouterResponse.self, decoder: JSONDecoder())
            .tryMap { decoded in
                guard let content = decoded.choices.first?.message.content else {
                    throw NSError(
                        domain: "OpenRouter",
                        code: -1,
                        userInfo: [NSLocalizedDescriptionKey: "No response from Ticket AI"]
                    )
                }
                return content
            }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}

// MARK: - ViewModel
class ChatBotViewModel: ObservableObject {

    @Published var messages: [ChatMessages] = [
        ChatMessages(
            text: "Hello 👋 I’m Ticket AI. How can I help you with your IT issue today?",
            isUser: false
        )
    ]

    @Published var inputText: String = ""

    private let aiService = OpenRouterService()
    private var cancellables = Set<AnyCancellable>()

    func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        messages.append(ChatMessages(text: text, isUser: true))
        inputText = ""

        let typingId = UUID()
        messages.append(ChatMessages(id: typingId, text: "Typing…", isUser: false))

        aiService.sendMessage(text)
            .sink { completion in
                if case let .failure(error) = completion {
                    self.messages.removeAll { $0.id == typingId }
                    self.messages.append(
                        ChatMessages(text: "⚠️ \(error.localizedDescription)", isUser: false)
                    )
                }
            } receiveValue: { reply in
                self.messages.removeAll { $0.id == typingId }
                self.messages.append(ChatMessages(text: reply, isUser: false))
            }
            .store(in: &cancellables)
    }
}

// MARK: - Chat Bubble UI
struct ChatBubbles: View {
    let message: ChatMessages

    var body: some View {
        HStack(alignment: .top, spacing: 10) {

            if !message.isUser {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.blue, Color.purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 34, height: 34)
                    .overlay(
                        Image(systemName: "sparkles")
                            .foregroundColor(.white)
                            .font(.system(size: 14))
                    )
            }

            Text(message.text)
                .font(.system(size: 15))
                .foregroundColor(message.isUser ? .white : .black)
                .padding(14)
                .background {
                    message.isUser
                    ? AnyView(
                        LinearGradient(
                            colors: [Color.blue, Color.purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    : AnyView(Color.white)
                }
                .cornerRadius(18)
                .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 2)

            if message.isUser { Spacer() }
        }
        .frame(maxWidth: .infinity, alignment: message.isUser ? .trailing : .leading)
        .padding(.horizontal)
        .padding(.vertical, 6)
    }
}

// MARK: - Preview
#Preview {
    ChatBotView()
}


