import SwiftUI

struct AdminSLAMonitorView: View {

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Spacer()

                Text("SLA Monitor")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    HStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(Color.red.opacity(0.15))
                                .frame(width: 48, height: 48)

                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text("12")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.red)

                            Text("Breached Tickets")
                                .font(.system(size: 14))
                                .foregroundColor(.red)
                        }

                        Spacer()
                    }
                    .padding()
                    .background(Color.red.opacity(0.08))
                    .cornerRadius(16)
                    .padding(.horizontal, 20)

                    Text("At Risk Tickets")
                        .font(.system(size: 16, weight: .semibold))
                        .padding(.horizontal, 20)

                    VStack(spacing: 16) {
                        slaTicketCard(id: "INC-2024-881", title: "Network Switch Failure - Floor 3", timeLeft: "15m left")
                        slaTicketCard(id: "INC-2024-882", title: "Network Switch Failure - Floor 3", timeLeft: "15m left")
                        slaTicketCard(id: "INC-2024-883", title: "Network Switch Failure - Floor 3", timeLeft: "15m left")
                    }
                    .padding(.horizontal, 20)

                    Spacer(minLength: 40)
                }
                .padding(.top, 24)
            }
        }
        .background(Color.white)
        // ✅ SYSTEM BACK BUTTON ENABLED
        .navigationTitle("SLA Monitor")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func slaTicketCard(id: String, title: String, timeLeft: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(id).font(.system(size: 14, weight: .medium))
                Text(title).font(.system(size: 13)).foregroundColor(.gray)
            }

            Spacer()

            Text(timeLeft)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.orange)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.orange.opacity(0.15))
                .cornerRadius(10)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}
