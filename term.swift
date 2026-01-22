import SwiftUI

struct TermsView: View {

    @State private var isAccepted: Bool = true
    @State private var navigateToLogin = false   // ✅ navigation trigger
    
    @Binding var path:NavigationPath

    var body: some View {
        VStack(alignment: .leading) {

            // Title
            Text("Terms & Privacy")
                .font(.system(size: 18, weight: .semibold))
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 16)

            Spacer().frame(height: 20)

            // Terms Content Card
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {

                    section(
                        title: "1. Acceptance of Terms",
                        text: "By accessing and using the POWERGRID IT Helpdesk application, you agree to be bound by these Terms and Conditions."
                    )

                    section(
                        title: "2. Data Privacy",
                        text: "We collect and process your data in accordance with our Privacy Policy. Your employee ID and ticket information are stored securely."
                    )

                    section(
                        title: "3. Acceptable Use",
                        text: "You agree to use this service only for official IT support purposes. Misuse may result in disciplinary action."
                    )

                    section(
                        title: "4. AI Features",
                        text: "AI is used to categorize and prioritize tickets. Automated decisions should be verified."
                    )
                }
                .padding()
            }
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.15), lineWidth: 1)
            )
            .padding(.horizontal, 24)

            Spacer().frame(height: 20)

            // Agreement Checkbox
            HStack(spacing: 12) {
                Button {
                    isAccepted.toggle()
                } label: {
                    Image(systemName: isAccepted ? "checkmark.square.fill" : "square")
                        .foregroundColor(isAccepted ? .blue : .gray)
                        .font(.system(size: 22))
                }

                Text("I agree to the Terms of Service and Privacy Policy")
                    .font(.system(size: 14))
            }
            .padding(.horizontal, 24)

            Spacer().frame(height: 24)

            // ✅ Accept & Continue
            Button(action: {
                path.append(AppRoute.login)
            }) {
                Text("Accept & Continue")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(isAccepted ? Color.blue : Color.blue.opacity(0.4))
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)
            .disabled(!isAccepted)

            Spacer()
        }
        .background(Color.white)

        // ✅ Navigation Destination
        
    }

    // Reusable section
    private func section(title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 15, weight: .semibold))

            Text(text)
                .font(.system(size: 14))
                .foregroundColor(.gray)
        }
    }
}
