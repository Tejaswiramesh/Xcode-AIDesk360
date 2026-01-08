import SwiftUI

struct AdminAddUserView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var username: String = ""
    @State private var department: String = ""
    @State private var description: String = ""

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Username
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Username")
                            .font(.system(size: 15, weight: .semibold))

                        TextField("Enter username", text: $username)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // MARK: - Department
                    VStack(alignment: .leading, spacing: 8) {
                        Text("ID")
                            .font(.system(size: 15, weight: .semibold))

                        TextField("Enter Id", text: $department)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // MARK: - Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Department")
                            .font(.system(size: 15, weight: .semibold))

                        TextField("Enter department", text: $department)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    Spacer(minLength: 60)
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            // MARK: - Continue Button
            Button(action: {
                // optional validation / API call
                dismiss()   // pops back
            }) {
                Text("Continue")
                    .font(.system(size: 16, weight: .semibold))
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
        // ✅ SYSTEM NAVIGATION BACK BUTTON
        .navigationTitle("Add User")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    
        AdminAddUserView()
    
}
