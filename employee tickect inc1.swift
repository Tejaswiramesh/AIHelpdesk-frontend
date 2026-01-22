import SwiftUI

struct EmployeeTicketINC1View: View {

    @State private var goToChat = false

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    Text("Ticket #INC-2024-001")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 16)

                    Text("Laptop Overheating and\nshutting down randomly")
                        .font(.system(size: 22, weight: .bold))
                        .padding(.horizontal, 24)

                    Text("""
My laptop (Asset #4492) keeps overheating when running multiple applications.
It shuts down automatically after 30 mins of usage.
""")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .padding(.horizontal, 24)

                    HStack(spacing: 16) {
                        Label("2 hours ago", systemImage: "clock")
                        Label("Hardware Category", systemImage: "wrench.and.screwdriver")
                    }
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                    .padding(.horizontal, 24)

                    Divider()
                        .padding(.horizontal, 24)

                    Text("Status Timeline")
                        .font(.system(size: 18, weight: .semibold))
                        .padding(.horizontal, 24)

                    VStack(alignment: .leading, spacing: 16) {
                        timelineItem(
                            color: .blue,
                            title: "Assigned to IT Support",
                            subtitle: "Assigned to Rahul Sharma • 10 mins ago"
                        )

                        timelineItem(
                            color: .green,
                            title: "Ticket Created",
                            subtitle: "Via Mobile App • 2 hours ago"
                        )
                    }
                    .padding(.horizontal, 24)

                    Spacer(minLength: 80)
                }
            }

            // Chat Button
            Button {
                goToChat = true
            } label: {
                HStack {
                    Image(systemName: "message.fill")
                    Text("Chat with Support")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(Color.blue)
                .cornerRadius(14)
                .padding(.horizontal, 24)
                .padding(.bottom, 16)
            }
        }
        .navigationTitle("Ticket Details")              // ✅ Back button appears
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $goToChat) {
            ChatSupportView()
        }
    }

    private func timelineItem(color: Color, title: String, subtitle: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(color)
                .frame(width: 10, height: 10)
                .padding(.top, 6)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()
        }
    }
}
