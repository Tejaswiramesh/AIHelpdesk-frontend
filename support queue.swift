import SwiftUI

struct SupportQueueView: View {

    @State private var selectedFilter: String = "High"

    let filters = ["High", "Medium", "Low", "SLA Breached"]

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Priority Filter Pills
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(filters, id: \.self) { filter in
                        Button {
                            selectedFilter = filter
                        } label: {
                            Text(filter)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(
                                    selectedFilter == filter ? .white : .gray
                                )
                                .padding(.vertical, 10)
                                .padding(.horizontal, 18)
                                .background(
                                    selectedFilter == filter
                                    ? Color.blue
                                    : Color.gray.opacity(0.15)
                                )
                                .cornerRadius(20)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
            }

            // MARK: - Ticket List
            ScrollView {
                VStack(spacing: 16) {

                    queueTicketCard(
                        id: "#INC-992",
                        title: "Server Downtime - HR Portal",
                        time: "10m ago"
                    )

                    queueTicketCard(
                        id: "#INC-995",
                        title: "Critical Security Patch Failed",
                        time: "30m ago"
                    )
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            Spacer()
        }
        .background(Color.white)
        .navigationTitle("My Queue")                  // ✅ Title shown
        .navigationBarTitleDisplayMode(.inline)       // ✅ Back button shown
    }

    // MARK: - Ticket Card
    private func queueTicketCard(
        id: String,
        title: String,
        time: String
    ) -> some View {

        VStack(alignment: .leading, spacing: 14) {

            Text(id)
                .font(.system(size: 12))
                .foregroundColor(.gray)

            Text(title)
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(.black)

            Divider()

            HStack {
                Text(time)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(18)
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

#Preview {
    SupportQueueView()
}
