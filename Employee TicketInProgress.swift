import SwiftUI

struct EmployeeTicketInProgressView: View {

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Spacer()

                Text("Ticket Status")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            // MARK: - Progress Icon
            Circle()
                .fill(Color.orange.opacity(0.15))
                .frame(width: 90, height: 90)
                .overlay(
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.orange)
                )
                .padding(.top, 16)

            // MARK: - Title
            Text("Work In Progress")
                .font(.system(size: 20, weight: .semibold))
                .padding(.top, 20)

            // MARK: - Subtitle
            Text("Agent is currently working on your issue.")
                .font(.system(size: 14))
                .foregroundColor(.gray)
                .padding(.top, 6)

            // MARK: - Current Action Card
            VStack(alignment: .leading, spacing: 8) {
                Text("Current Action")
                    .font(.system(size: 14, weight: .semibold))

                Text("Running diagnostics on remote system to identify heating cause.")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.gray.opacity(0.08))
            .cornerRadius(14)
            .padding(.horizontal, 24)
            .padding(.top, 24)

            Spacer()
        }
        .background(Color.white)

        // ✅ KEEP NAV BAR VISIBLE
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    
        EmployeeTicketInProgressView()
    
}
