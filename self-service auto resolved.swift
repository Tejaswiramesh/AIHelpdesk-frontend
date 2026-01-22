import SwiftUI

struct SelfServiceAutoResolvedView: View {

    var body: some View {
        VStack {

            Spacer()

            // MARK: - Success Icon
            ZStack {
                Circle()
                    .fill(Color.purple.opacity(0.15))
                    .frame(width: 90, height: 90)

                Image(systemName: "sparkles")
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundColor(.purple)
            }

            // MARK: - Title
            Text("Issue Resolved!")
                .font(.system(size: 22, weight: .bold))
                .padding(.top, 24)

            // MARK: - Subtitle
            Text("Your password has been reset successfully with Bujji's help.")
                .font(.system(size: 15))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.top, 8)
                .padding(.horizontal, 32)

            Spacer().frame(height: 40)

            // MARK: - Back to Dashboard Button
            Button(action: {
                // TODO: Navigate to Dashboard
            }) {
                Text("Back to Dashboard")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)

            Spacer().frame(height: 16)

            // MARK: - Raise Ticket Option
            Button(action: {
                // TODO: Navigate to Raise Ticket screen
            }) {
                Text("Still facing issues? Raise a ticket")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .background(Color.white)
    }
}

#Preview {
    SelfServiceAutoResolvedView()
}
