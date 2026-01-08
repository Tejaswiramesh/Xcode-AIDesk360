import SwiftUI

struct EmployeeDashboardView: View {

    // MARK: - Navigation States
    @State private var goToRaiseTicket = false
    @State private var goToBujji = false
    @State private var goToTickets = false
    @State private var goToNotifications = false
    @State private var goToTicketDetail = false
    @State private var goToKnowledge = false
    @State private var goToHelp = false
    @State private var goToProfile = false
    
    @Binding var path:NavigationPath

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Header
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Hello, Aruna")
                                .font(.system(size: 22, weight: .bold))
                            Text("How can we help you today?")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        }

                        Spacer()

                        Button {
                            goToNotifications = true
                        } label: {
                            Image(systemName: "bell")
                                .font(.system(size: 18))
                                .foregroundColor(.black)
                                .padding(10)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                    // MARK: - Ticket Status Cards
                    HStack(spacing: 12) {
                        statusCard(count: "3", title: "Open", color: .blue)
                        statusCard(count: "1", title: "In Progress", color: .orange)
                        statusCard(count: "12", title: "Closed", color: .green)
                    }
                    .padding(.horizontal, 24)

                    // MARK: - Quick Actions
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Quick Actions")
                            .font(.system(size: 18, weight: .semibold))

                        HStack(spacing: 12) {

                            Button {
                                goToRaiseTicket = true
                            } label: {
                                quickActionCard(
                                    icon: "plus",
                                    title: "Raise Ticket",
                                    subtitle: "Get help now",
                                    bg: .blue,
                                    textColor: .white
                                )
                            }

//                            Button {
//                                goToBujji = true
//                            } label: {
//                                quickActionCard(
//                                    icon: "magnifyingglass",
//                                    title: "Bujji",
//                                    subtitle: "Support",
//                                    bg: .white,
//                                    textColor: .black
//                                )
//                            }
                        }
                    }
                    .padding(.horizontal, 24)

                    // MARK: - Recent Tickets
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Recent Tickets")
                                .font(.system(size: 18, weight: .semibold))

                            Spacer()

                            Button("View All") {
                                goToTickets = true
                            }
                            .font(.system(size: 14))
                            .foregroundColor(.blue)
                        }

                        Button {
                            goToTicketDetail = true
                        } label: {
                            ticketCard(
                                id: "#INC-2024-001",
                                title: "Laptop Overheating",
                                time: "2h ago"
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                }
            }
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)

        // MARK: - Navigation Destinations
        .navigationDestination(isPresented: $goToRaiseTicket) {
            RaiseTicketView(path: $path)
        }
        
        .navigationDestination(isPresented: $goToTickets) {
            EmployeeTicketsView()
        }
        .navigationDestination(isPresented: $goToNotifications) {
            EmployeeNotificationsView()
        }
        .navigationDestination(isPresented: $goToTicketDetail) {
            EmployeeTicketINC1View()
        }
       
        .navigationDestination(isPresented: $goToHelp) {
            SelfServiceView(path: $path)
        }
        .navigationDestination(isPresented: $goToProfile) {
            EmployeeProfileView()
        }
    }

    // MARK: - Components

    private func statusCard(count: String, title: String, color: Color) -> some View {
        VStack(spacing: 6) {
            Text(count)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(color)
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.gray.opacity(0.15))
        )
    }

    private func ticketCard(id: String, title: String, time: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(id)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                Text(time)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15))
        )
    }

    private func quickActionCard(
        icon: String,
        title: String,
        subtitle: String,
        bg: Color,
        textColor: Color
    ) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(textColor)
                .padding(8)
                .background(textColor.opacity(0.25))
                .cornerRadius(8)

            VStack(alignment: .leading) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(textColor)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(textColor.opacity(0.8))
            }
            Spacer()
        }
        .padding()
        .background(bg)
        .cornerRadius(16)
    }

    private func tabButton(
        icon: String,
        title: String,
        active: Bool = false,
        action: (() -> Void)? = nil
    ) -> some View {
        Button {
            action?()
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .foregroundColor(active ? .blue : .gray)
                Text(title)
                    .font(.system(size: 11))
                    .foregroundColor(active ? .blue : .gray)
            }
            .frame(maxWidth: .infinity)
        }
        .disabled(active)
    }

}
