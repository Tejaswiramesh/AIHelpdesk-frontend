import SwiftUI

struct SelfServiceEmailView: View {

    @State private var showNotSyncing = false
    @State private var showAccountLocked = false

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Screen Title (content only)
            Text("Email Help")
                .font(.system(size: 18, weight: .semibold))
                .padding(.top, 16)

            Divider().padding(.top, 8)

            ScrollView {
                VStack(spacing: 16) {
                    assistantBubble("Having trouble accessing Outlook?")
                    assistantBubble("Is your account locked or not syncing?")
                }
                .padding(24)
            }

            // Quick action buttons
            HStack(spacing: 12) {
                Button {
                    showNotSyncing = true
                } label: {
                    Text("Not Syncing")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(Color.blue)
                        .cornerRadius(12)
                }

                Button {
                    showAccountLocked = true
                } label: {
                    Text("Account Locked")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(Color.blue)
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 12)

            Spacer()
        }
        // ✅ KEEP DEFAULT BACK BUTTON
        .navigationTitle("")                      // keep nav title empty
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
        .background(Color.white)
        .alert("Not Syncing", isPresented: $showNotSyncing) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("If emails are not syncing, try refreshing, checking network connectivity, or removing and re-adding the account in Outlook.")
        }
        .alert("Account Locked", isPresented: $showAccountLocked) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("If your account is locked, reset your password or contact IT to unlock your account.")
        }
    }

    // MARK: - Assistant Chat Bubble
    private func assistantBubble(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 15))
            .padding()
            .background(Color.gray.opacity(0.12))
            .cornerRadius(16)
    }
}
