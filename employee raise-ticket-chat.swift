import SwiftUI

struct RaiseTicketChatView: View {

    // ✅ Central navigation binding
    @Binding var path: NavigationPath

    @State private var issueText: String = ""
    @Environment(\.dismiss) private var dismiss

    let messages: [ChatMessage] = [
        ChatMessage(
            text: "Hi Aruna! I'm Bujji, your IT Assistant. Describe your issue, and I'll help you categorize it or find a quick solution.",
            isSender: false,
            time: "Just now"
        )
    ]

    var body: some View {

        VStack {

            // MARK: - Header
            HStack(spacing: 12) {
                Button {
                    // Prefer dismissing the current presentation; fallback to popping the path if needed
                    dismiss()
                } label: {
                    Image(systemName:"chevron.left")
                    Spacer()
                }
                Text("Bujji Support")
                    .font(.system(size: 17, weight: .semibold))

            }
            .padding(.horizontal)
            .padding(.top, 8)

            Divider()

            // MARK: - Chat Area
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    ForEach(messages) { message in
                        ChatBubble(message: message)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
            }

            Spacer()

            // MARK: - Input Bar
            VStack(spacing: 6) {

                HStack(spacing: 10) {
                    Image(systemName: "paperclip")
                        .foregroundColor(.gray)

                    TextField("Type your issue...", text: $issueText)

                    Button {
                        sendMessage()
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .foregroundColor(.white)
                            .frame(width: 36, height: 36)
                            .background(Color.blue)
                            .clipShape(Circle())
                    }
                }
                .padding(12)
                .background(Color.gray.opacity(0.12))
                .cornerRadius(22)

                Button {
                        // 🔥 Go to manual ticket form
                        path.append(AppRoute.raiseTicket)
                } label: {
                    Text("Prefer manual form? Click here")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
            .padding()
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)
    }

    // MARK: - Actions
    private func sendMessage() {
        guard !issueText.isEmpty else { return }
        issueText = ""

        // Simulate AI → go to category
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            path.append(AppRoute.aiCategory)
        }
    }
}
#Preview {
    NavigationStack {
        RaiseTicketChatView(path: .constant(NavigationPath()))
    }
}
