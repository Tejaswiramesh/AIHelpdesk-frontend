import SwiftUI

struct TicketClosedView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {

            Spacer()

            // MARK: - Icon
            Circle()
                .fill(Color.gray.opacity(0.15))
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: "tray.fill")
                        .font(.system(size: 28))
                        .foregroundColor(.gray)
                )

            // MARK: - Title
            Text("Ticket Closed")
                .font(.system(size: 20, weight: .semibold))
                .padding(.top, 20)

            // MARK: - Description
            Text("Thank you for confirming. This ticket is now archived.")
                .font(.system(size: 14))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.top, 8)
                .padding(.horizontal, 32)

            // MARK: - Closed Info
            Text("Closed on Oct 24, 2024 at 14:30 PM")
                .font(.system(size: 13))
                .foregroundColor(.gray)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.08))
                .cornerRadius(14)
                .padding(.horizontal, 24)
                .padding(.top, 24)

            Spacer()

            // MARK: - Give Feedback Button
            Button(action: {
                // TODO: Navigate to feedback screen
            }) {
                Text("Give Feedback")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 24)
            }
        }
        .background(Color.white)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                }
            }
        }
    }
}

#Preview {
    TicketClosedView()
}
