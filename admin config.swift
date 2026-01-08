import SwiftUI

struct AdminConfigView: View {

    // Central navigation binding so the Save action can route the app
    @Binding var path: NavigationPath

    @State private var highPriorityHours: String = "4"
    @State private var mediumPriorityHours: String = "24"
    @State private var autoCategorizationEnabled: Bool = true

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Custom Header (NO NAVIGATION)
            HStack {
                Spacer()

                Text("Configuration")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 32) {

                    // MARK: - SLA Thresholds
                    VStack(alignment: .leading, spacing: 20) {

                        Text("SLA Thresholds")
                            .font(.system(size: 18, weight: .semibold))

                        VStack(alignment: .leading, spacing: 8) {
                            Text("High Priority (Hours)")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)

                            TextField("", text: $highPriorityHours)
                                .keyboardType(.numberPad)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                )
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Medium Priority (Hours)")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)

                            TextField("", text: $mediumPriorityHours)
                                .keyboardType(.numberPad)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                )
                        }
                    }

                    // MARK: - AI Settings
                    VStack(alignment: .leading, spacing: 16) {

                        Text("AI Settings")
                            .font(.system(size: 18, weight: .semibold))

                        HStack {
                            Text("Auto-Categorization")
                                .font(.system(size: 15))

                            Spacer()

                            Toggle("", isOn: $autoCategorizationEnabled)
                                .labelsHidden()
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(14)
                    }

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            // MARK: - Save Button
            Button(action: {
                // Save configuration changes (persist logic omitted)
                // Then return to the Admin Dashboard (reset to top-level)
                path = NavigationPath()
                path.append(AppRoute.adminDashboard)
            }) {
                Text("Save Changes")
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
    }
}

#Preview {
    @State var path = NavigationPath()
    AdminConfigView(path: $path)
}
