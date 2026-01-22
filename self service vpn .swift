import SwiftUI

struct SelfServiceVPNView: View {

    @State private var showError619 = false
    @State private var showError800 = false

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Title (content only, not a back button)
            Text("VPN Troubleshoot")
                .font(.system(size: 18, weight: .semibold))
                .padding(.top, 16)

            Divider().padding(.top, 8)

            ScrollView {
                VStack(spacing: 16) {
                    assistantBubble("VPN connection failed?")
                    assistantBubble("Are you seeing an error code?")
                }
                .padding(24)
            }

            // Error quick-actions
            HStack(spacing: 12) {
                Button {
                    showError619 = true
                } label: {
                    Text("Error 619")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(Color.blue)
                        .cornerRadius(12)
                }

                Button {
                    showError800 = true
                } label: {
                    Text("Error 800")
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
        .navigationTitle("")                      // keep title empty
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(false)
        .background(Color.white)
        .alert("Error 619", isPresented: $showError619) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Error 619: VPN client failed to establish a connection. Try restarting the VPN service, checking your network/firewall settings, or contacting IT.")
        }
        .alert("Error 800", isPresented: $showError800) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Error 800: Cannot establish a VPN connection. Verify server address, credentials, and network reachability.")
        }
    }

    private func assistantBubble(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 15))
            .padding()
            .background(Color.gray.opacity(0.12))
            .cornerRadius(16)
    }
}
