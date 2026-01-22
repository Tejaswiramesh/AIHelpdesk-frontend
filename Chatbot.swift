//
//  Chatbot.swift
//  AIDesk360
//
//  Created by sai tejaswini on 05/01/26.
//

import SwiftUI
import Combine

// MARK: - Main ChatBot View
struct ChatBotView: View {

    @StateObject private var vm = ChatBotViewModel()

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [Color(.systemGroupedBackground), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Ticket AI")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text("AIDesk360 • Online")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                    }

                    Spacer()

                    Image(systemName: "sparkles")
                        .foregroundColor(.white)
                        .font(.title3)
                }
                .padding()
                .background(
                    LinearGradient(
                        colors: [Color.blue, Color.purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )

                // MARK: Messages
                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        VStack {
                            ForEach(vm.messages) { message in
                                ChatBubbles(message: message)
                                    .id(message.id)
                            }
                        }
                        .padding(.top, 12)
                    }
                    .onChange(of: vm.messages.count) { _ in
                        if let lastId = vm.messages.last?.id {
                            withAnimation {
                                proxy.scrollTo(lastId, anchor: .bottom)
                            }
                        }
                    }
                }

                // MARK: Input Bar
                HStack(spacing: 12) {
                    TextField("Describe your IT issue…", text: $vm.inputText)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .cornerRadius(22)
                        .shadow(color: .black.opacity(0.1), radius: 4)

                    Button(action: vm.sendMessage) {
                        Image(systemName: "arrow.up")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .bold))
                            .frame(width: 44, height: 44)
                            .background(
                                LinearGradient(
                                    colors: vm.inputText.isEmpty
                                    ? [Color.gray, Color.gray]
                                    : [Color.blue, Color.purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .clipShape(Circle())
                    }
                    .disabled(vm.inputText.isEmpty)
                }
                .padding()
                .background(Color(.systemGroupedBackground))
            }
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}

// MARK: - Message Model
struct ChatMessages: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

// MARK: - MOCK BACKEND SERVICE
class BackendService {

    func sendMessage(_ text: String) -> AnyPublisher<String, Never> {

        let lowerText = text.lowercased()
        let reply: String

        if lowerText.contains("login") {
            reply = "This looks like a login issue. Shall I raise a ticket for you?"

        } else if lowerText.contains("laptop") || lowerText.contains("computer") {
            reply = "This seems to be a hardware issue. Is the device powering on?"

        } else if lowerText.contains("network") || lowerText.contains("wifi") {
            reply = "This looks like a network issue. Are you connected to Wi-Fi?"

        } else if lowerText.contains("email") {
            reply = "This seems to be an email issue. Are you unable to send or receive emails?"

        } else if lowerText.contains("not resolved")
                    || lowerText.contains("still issue")
                    || lowerText.contains("not working")
                    || lowerText.contains("cannot fix")
                    || lowerText.contains("can't fix")
                    || lowerText.contains("manual") {

            reply = """
            I’m sorry 😔 I’m unable to resolve this issue automatically.

            👉 Please raise the ticket manually through the Helpdesk portal
            or contact the IT support team.
            """

        } else {
            reply = "I can help with IT issues. Please provide more details."
        }

        return Just(reply)
            .delay(for: .seconds(1), scheduler: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}

// MARK: - ViewModel
class ChatBotViewModel: ObservableObject {

    @Published var messages: [ChatMessages] = [
        ChatMessages(
            text: "Hello 👋 I’m Ticket AI. How can I help you with your IT issue today?",
            isUser: false
        )
    ]

    @Published var inputText: String = ""

    private let service = BackendService()
    private var cancellables = Set<AnyCancellable>()

    func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        messages.append(ChatMessages(text: text, isUser: true))
        inputText = ""

        messages.append(ChatMessages(text: "Typing…", isUser: false))

        service.sendMessage(text)
            .sink { reply in
                self.messages.removeLast()
                self.messages.append(ChatMessages(text: reply, isUser: false))
            }
            .store(in: &cancellables)
    }
}

// MARK: - Chat Bubble UI
struct ChatBubbles: View {
    let message: ChatMessages

    var body: some View {
        HStack(alignment: .top, spacing: 10) {

            if !message.isUser {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color.blue, Color.purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 34, height: 34)
                    .overlay(
                        Image(systemName: "sparkles")
                            .foregroundColor(.white)
                            .font(.system(size: 14))
                    )
            }

            Text(message.text)
                .font(.system(size: 15))
                .foregroundColor(message.isUser ? .white : .black)
                .padding(14)
                .background(
                    message.isUser
                    ? AnyView(
                        LinearGradient(
                            colors: [Color.blue, Color.purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    : AnyView(Color.white)
                )
                .cornerRadius(18)
                .shadow(color: .black.opacity(0.08), radius: 4)

            if message.isUser { Spacer() }
        }
        .frame(maxWidth: .infinity, alignment: message.isUser ? .trailing : .leading)
        .padding(.horizontal)
        .padding(.vertical, 6)
    }
}

// MARK: - Preview
#Preview {
    ChatBotView()
}
