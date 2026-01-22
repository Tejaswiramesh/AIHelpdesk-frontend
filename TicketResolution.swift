import SwiftUI

struct TicketResolutionView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header (NO BACK BUTTON)
            HStack {
                Spacer()

                Text("Resolution Update")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // Issue Resolved Status
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)

                        Text("Issue Resolved")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.green)
                    }
                    .padding(.top, 24)

                    // Resolution Notes
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Resolution Notes")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.green)

                        Text("""
Updated BIOS firmware to version 2.14 and cleaned cooling fans.
Stress test passed with normal temperatures.
""")
                        .font(.system(size: 13))
                        .foregroundColor(.green.opacity(0.9))
                    }
                    .padding()
                    .background(Color.green.opacity(0.12))
                    .cornerRadius(14)

                    // Info Text
                    Text("Please confirm if the issue is resolved on your end to close this ticket.")
                        .font(.system(size: 13))
                        .foregroundColor(.gray)

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }

            // MARK: - Action Button (ONLY NAVIGATION)
            Button(action: {
                dismiss()   // ✅ Navigate back to Dashboard
            }) {
                Text("Yes, Close Ticket")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .background(Color.white)
    }
}
