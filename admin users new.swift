import SwiftUI

struct AdminAddUserView: View {

    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = AdminAddUserViewModel()

    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var selectedRole: String = "Employee"
    @State private var errorMessage: String?

    let roles = ["Employee", "IT Support"]

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Name
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Name")
                            .font(.system(size: 15, weight: .semibold))

                        TextField("Enter name", text: $name)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // MARK: - Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.system(size: 15, weight: .semibold))

                        TextField("Enter email", text: $email)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // MARK: - Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(.system(size: 15, weight: .semibold))

                        SecureField("Enter password", text: $password)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // MARK: - Role
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Role")
                            .font(.system(size: 15, weight: .semibold))

                        Picker("Select Role", selection: $selectedRole) {
                            ForEach(roles, id: \.self) { role in
                                Text(role).tag(role)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    Spacer(minLength: 60)
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding(.horizontal, 20)
            }

            // MARK: - Continue Button
            Button(action: {
                errorMessage = nil
                viewModel.registerUser(name: name, email: email, password: password, role: selectedRole) { success, message in
                    if success {
                        dismiss()
                    } else {
                        errorMessage = message ?? "Failed to add user"
                    }
                }
            }) {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(height: 54)
                } else {
                    Text("Continue")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(Color.blue)
                        .cornerRadius(16)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
            .disabled(viewModel.isLoading)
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
