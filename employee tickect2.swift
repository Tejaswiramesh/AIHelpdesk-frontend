import SwiftUI

struct EmployeeTicket2View: View {

    enum TicketFilter {
        case all, open, closed
    }

    @State private var selectedFilter: TicketFilter = .closed

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(spacing: 20) {

                    // MARK: - Header
                    HStack {
                        

                        Spacer()

                        Text("My Tickets")
                            .font(.system(size: 18, weight: .semibold))

                        Spacer()
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                    // MARK: - Filter Tabs
                    HStack(spacing: 12) {
                        filterTab(title: "All", filter: .all)
                        filterTab(title: "Open", filter: .open)
                        filterTab(title: "Closed", filter: .closed)
                    }
                    .padding(.horizontal, 24)

                    // MARK: - Closed Tickets
                    VStack(spacing: 16) {
                        ticketCard(
                            id: "#INC-2024-003",
                            title: "Software Installation",
                            time: "1d ago"
                        )

                        ticketCard(
                            id: "#INC-2024-004",
                            title: "Email Access Issue",
                            time: "3d ago"
                        )

                        ticketCard(
                            id: "#INC-2024-005",
                            title: "Printer Not Working",
                            time: "1w ago"
                        )
                    }
                    .padding(.horizontal, 24)

                    Spacer(minLength: 30)
                }
            }

            // MARK: - Bottom Tab Bar
            Divider()
            HStack {
                tabItem(icon: "house.fill", title: "Home", isActive: true)
                tabItem(icon: "book", title: "Knowledge")
                tabItem(icon: "questionmark.circle", title: "Help")
                tabItem(icon: "person", title: "Profile")
            }
            .padding(.vertical, 10)
        }
        .background(Color.white)
    }

    // MARK: - Components

    private func filterTab(title: String, filter: TicketFilter) -> some View {
        Button(action: {
            selectedFilter = filter
        }) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(selectedFilter == filter ? .black : .gray)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    selectedFilter == filter
                    ? Color.white
                    : Color.gray.opacity(0.1)
                )
                .cornerRadius(12)
        }
    }

    private func ticketCard(id: String, title: String, time: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(id)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)

                Text(title)
                    .font(.system(size: 16, weight: .semibold))

                Text(time)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }

    private func tabItem(icon: String, title: String, isActive: Bool = false) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(isActive ? .blue : .gray)
            Text(title)
                .font(.system(size: 11))
                .foregroundColor(isActive ? .blue : .gray)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    EmployeeTicket2View()
}
