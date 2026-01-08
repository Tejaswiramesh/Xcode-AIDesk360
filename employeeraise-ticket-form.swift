import SwiftUI

struct RaiseTicketView: View {

    // ✅ Central navigation
    @Binding var path: NavigationPath

    @State private var subject: String = ""
    @State private var selectedCategory: String = "Hardware"
    @State private var description: String = ""

    let categories = ["Hardware", "Software", "Network", "Security"]

    var body: some View {

        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Button {
                    // Always go back to Employee Dashboard (don't accidentally pop to login)
                    path = NavigationPath()
                    path.append(AppRoute.employeedashboard)
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)
                }

                Spacer()

                Text("Raise Ticket")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()

                // placeholder to keep title centered
                Color.clear.frame(width: 20, height: 20)
            }
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Subject
                    Text("Subject")
                        .font(.system(size: 14, weight: .medium))

                    TextField("Brief summary of the issue", text: $subject)
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.gray.opacity(0.3))
                        )

                    // MARK: - Category
                    Text("Category")
                        .font(.system(size: 14, weight: .medium))

                    Picker("Category", selection: $selectedCategory) {
                        ForEach(categories, id: \.self) { category in
                            Text(category)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.gray.opacity(0.3))
                    )

                    // MARK: - Description
                    Text("Description")
                        .font(.system(size: 14, weight: .medium))

                    TextEditor(text: $description)
                        .frame(height: 120)
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.gray.opacity(0.3))
                        )
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            // MARK: - Submit Button
            Button {
                // 🔥 Navigate to AI Category Analysis
                path.append(AppRoute.aiCategory)   // ✅ FIXED
            } label: {
                Text("Submit Ticket")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(16)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
            }
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)
    }
}
