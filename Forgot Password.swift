import SwiftUI
import Combine

// MARK: - View
struct ForgotPasswordView: View {

    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = ForgotPasswordViewModel()

    @Binding var path: NavigationPath

    var body: some View {

        VStack(alignment: .leading) {

            Text("Forgot Password?")
                .font(.system(size: 26, weight: .bold))

            Text("Reset your password using your registered email")
                .font(.system(size: 15))
                .foregroundColor(.gray)
                .padding(.top, 6)

            Spacer().frame(height: 30)

            // Email
            Text("Email Address")
            TextField("you@example.com", text: $viewModel.email)
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(14)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)

            Spacer().frame(height: 20)

            // New Password
            Text("New Password")
            SecureField("Enter new password", text: $viewModel.newPassword)
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(14)

            Spacer().frame(height: 20)

            // Confirm Password
            Text("Confirm Password")
            SecureField("Re-enter new password", text: $viewModel.confirmPassword)
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(14)

            Spacer()

            // Error Message
            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            }

            // Reset Button
            Button {
                viewModel.resetPassword {
                    dismiss()
                }
            } label: {

                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                } else {
                    Text("Reset Password")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                }
            }
            .background(Color.blue)
            .cornerRadius(14)
            .disabled(viewModel.isLoading)

            Spacer().frame(height: 20)
        }
        .padding(.horizontal, 24)
    }
}

////////////////////////////////////////////////////

// MARK: - ViewModel
class ForgotPasswordViewModel: ObservableObject {

    @Published var email = ""
    @Published var newPassword = ""
    @Published var confirmPassword = ""

    @Published var isLoading = false
    @Published var errorMessage: String?

    private func validate() -> Bool {

        if email.isEmpty {
            errorMessage = "Email is required"
            return false
        }

        if newPassword.count < 6 {
            errorMessage = "Password must be at least 6 characters"
            return false
        }

        if newPassword != confirmPassword {
            errorMessage = "Passwords do not match"
            return false
        }

        return true
    }

    func resetPassword(onSuccess: @escaping () -> Void) {

        guard validate() else { return }

        isLoading = true
        errorMessage = nil

        let requestBody = ForgotPasswordRequest(
            email: email,
            password: newPassword
        )

        NetworkManager.shared.request(
            urlString: "\(API.baseURL)/auth/forgot_password.php",
            method: .post,
            body: requestBody
        ) { (result: Result<ForgotPasswordResponse, Error>) in

            self.isLoading = false

            switch result {
            case .success(let response):
                if response.success {
                    onSuccess()
                } else {
                    self.errorMessage = response.message
                }

            case .failure:
                self.errorMessage = "Network error. Please try again."
            }
        }
    }
}
// MARK: - Request Model
struct ForgotPasswordRequest: Encodable {
    let email: String
    let password: String
}

// MARK: - Response Model
struct ForgotPasswordResponse: Decodable {
    let success: Bool
    let message: String
}
