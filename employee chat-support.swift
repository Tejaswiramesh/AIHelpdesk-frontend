import SwiftUI

// MARK: - Main Chat Screen
struct ChatSupportView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var messageText: String = ""

    // Static sample messages (UI only)
    let messages: [ChatMessage] = [
        ChatMessage(
            text: "Hello! I see you're facing heating issues. Is it happening when plugged in?",
            isSender: false,
            time: "Just now"
        ),
        ChatMessage(
            text: "Yes, mostly when charging and running Teams.",
            isSender: true,
            time: "Just now"
        )
    ]

    var body: some View {
        VStack {

            // MARK: - Header (NO BACK BUTTON)
            Text("Chat with Rahul")
                .font(.system(size: 17, weight: .semibold))
                .padding()
                .background(Color.white)

            Divider()

            // MARK: - Messages
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(messages) { message in
                        ChatBubble(message: message)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
            }

            Spacer()

            // MARK: - Input Bar
            HStack(spacing: 12) {

                TextField("Type a message...", text: $messageText)
                    .padding()
                    .background(Color.gray.opacity(0.12))
                    .cornerRadius(22)

                Button(action: {
                    // TODO: Send message
                    messageText = ""
                }) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Color.blue)
                        .clipShape(Circle())
                }
                .disabled(messageText.trimmingCharacters(in: .whitespaces).isEmpty)
            }
            .padding()
            .background(Color.white)
        }
        .background(Color.white)
    }
}

#Preview {
    ChatSupportView()
}

//////////////////////////////////////////////////////////////////
// MARK: - Chat Message Model
//////////////////////////////////////////////////////////////////

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isSender: Bool
    let time: String
}

//////////////////////////////////////////////////////////////////
// MARK: - Chat Bubble View
//////////////////////////////////////////////////////////////////

struct ChatBubble: View {

    let message: ChatMessage

    var body: some View {
        VStack(
            alignment: message.isSender ? .trailing : .leading,
            spacing: 4
        ) {

            Text(message.text)
                .font(.system(size: 15))
                .padding()
                .background(
                    message.isSender
                    ? Color.blue.opacity(0.15)
                    : Color.gray.opacity(0.15)
                )
                .cornerRadius(16)
                .frame(
                    maxWidth: UIScreen.main.bounds.width * 0.75,
                    alignment: message.isSender ? .trailing : .leading
                )

            Text(message.time)
                .font(.system(size: 11))
                .foregroundColor(.gray)
                .padding(message.isSender ? .trailing : .leading, 6)
        }
        .frame(
            maxWidth: .infinity,
            alignment: message.isSender ? .trailing : .leading
        )
    }
}
