import SwiftUI

struct SelfServicePasswordView: View {

    var body: some View {
        VStack(spacing: 0) {

            Text("Password Reset")
                .font(.system(size: 18, weight: .semibold))
                .padding(.top, 16)

            Divider().padding(.top, 8)

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    chatBubble("Hi! Locked out of your account?")
                    chatBubble("Is this for Windows login or Email?")
                }
                .padding(24)
            }

            Spacer()

            HStack(spacing: 16) {
                primaryButton("Windows")
                secondaryButton("Email")
            }
            .padding(24)
        }
        // ✅ KEEP DEFAULT BACK BUTTON
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
        .background(Color.white)
    }

    private func chatBubble(_ text: String) -> some View {
        Text(text)
            .padding()
            .background(Color.gray.opacity(0.12))
            .cornerRadius(16)
    }

    private func primaryButton(_ title: String) -> some View {
        Text(title)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(14)
    }

    private func secondaryButton(_ title: String) -> some View {
        Text(title)
            .frame(maxWidth: .infinity, minHeight: 50)
            .background(Color.gray.opacity(0.12))
            .foregroundColor(.blue)
            .cornerRadius(14)
    }
}
