import SwiftUI

/// CreateAccountView has been deprecated in favour of admin-managed account creation.
/// Account creation is performed by Admins via `AdminAddUserView`.
struct CreateAccountView: View {
    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("Account creation is managed by your administrator.")
                .font(.system(size: 17))
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding()

            Text("If you need access, please contact your Admin to create an account for you.")
                .font(.system(size: 14))
                .multilineTextAlignment(.center)
                .foregroundColor(.gray.opacity(0.9))
                .padding(.horizontal, 24)

            Spacer()
        }
        .background(Color.white)
    }
}

#Preview {
    CreateAccountView()
}
