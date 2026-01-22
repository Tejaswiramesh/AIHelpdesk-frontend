import SwiftUI

struct LoginView: View {

    // MARK: - Inputs
    @State private var employeeIdOrEmail: String = ""
    @State private var password: String = ""
    @State private var selectedRole: String = "Employee"

    // UI Error
    @State private var uiError: String?

    @StateObject private var viewModel = LoginViewModel()

    let roles = ["Employee", "IT Support", "Admin"]

    @Binding var path: NavigationPath

    var body: some View {

        VStack(alignment: .leading) {

            Spacer().frame(height: 40)

            // App Icon
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.blue)
                    .frame(width: 44, height: 44)

                Image(systemName: "bolt.fill")
                    .foregroundColor(.white)
            }

            // Title
            Text("Welcome Back")
                .font(.system(size: 26, weight: .bold))
                .padding(.top, 20)

            // Subtitle
            Text("Sign in to access your IT dashboard")
                .font(.system(size: 15))
                .foregroundColor(.gray)
                .padding(.top, 4)

            Spacer().frame(height: 30)

            // MARK: - Role Selection
            Text("Role")
                .font(.system(size: 14, weight: .medium))

            Picker("Select Role", selection: $selectedRole) {
                ForEach(roles, id: \.self) { role in
                    Text(role)
                }
            }
            .pickerStyle(.menu)
            .frame(maxWidth: .infinity, minHeight: 50)
            .padding(.horizontal)
            .background(Color.gray.opacity(0.12))
            .cornerRadius(12)
            .padding(.top, 6)

            Spacer().frame(height: 20)

            // MARK: - Email / Employee ID
            Text("Employee ID or Email")
                .font(.system(size: 14, weight: .medium))

            TextField("e.g. EMP1234 or name@gmail.com", text: $employeeIdOrEmail)
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(12)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
                .padding(.top, 6)

            Spacer().frame(height: 20)

            // MARK: - Password
            Text("Password")
                .font(.system(size: 14, weight: .medium))

            SecureField("Password", text: $password)
                .padding()
                .background(Color.gray.opacity(0.12))
                .cornerRadius(12)
                .padding(.top, 6)

            // Forgot Password
            Button {
                path.append(AppRoute.forgotPassword)
            } label: {
                Text("Forgot password?")
                    .font(.system(size: 14))
                    .foregroundColor(.black)
            }
            .padding(.top, 10)

            Spacer().frame(height: 20)

            // ❌ UI ERROR MESSAGE
            if let error = uiError {
                Text(error)
                    .foregroundColor(.red)
                    .font(.system(size: 14))
            }

            Spacer().frame(height: 10)

            // MARK: - LOGIN BUTTON
            Button(action: handleLogin) {

                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                } else {
                    Text("Log In")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                }
            }
            .background(Color.blue)
            .cornerRadius(14)
            .disabled(viewModel.isLoading)

            Spacer()

            Text("By continuing, you agree to our Terms of Service and Privacy Policy.")
                .font(.system(size: 11))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.bottom, 16)
                .frame(maxWidth: .infinity)
        }
        .padding(.horizontal, 24)
        .background(Color.white)
    }

    // MARK: - Login Logic (BEST PRACTICE)
    private func handleLogin() {

        // 🔒 UI VALIDATION (BLOCK IMMEDIATELY)
        guard !employeeIdOrEmail.isEmpty else {
            uiError = "Email or Employee ID is required"
            return
        }

        guard !password.isEmpty else {
            uiError = "Password is required"
            return
        }

        uiError = nil

        // 🔐 API AUTHENTICATION
        viewModel.login(
            email: employeeIdOrEmail,
            password: password
        ) { success, message in

            if success {

                // ✅ Navigate ONLY after API success
                switch selectedRole {
                case "Admin":
                    path.append(AppRoute.adminDashboard)
                case "Employee":
                    path.append(AppRoute.employeedashboard)
                case "IT Support":
                    path.append(AppRoute.ITdashboard)
                default:
                    break
                }

            } else {
                uiError = message ?? "Invalid login credentials"
            }
        }
    }
}

#Preview {
   
        @State var path = NavigationPath()
        
        LoginView(path: $path)
    }

