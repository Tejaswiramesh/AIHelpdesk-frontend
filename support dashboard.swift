import SwiftUI

struct SupportDashboardView: View {

    @State private var selectedTab: String = "My Queue"
    @State private var navigateToTicket = false
    @State private var navigateToInsights = false
    @State private var navigateToProfile = false

    let tabs = ["My Queue", "Team Unassigned", "Resolved"]
    @Binding var path:NavigationPath


    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: - Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Support Dashboard")
                            .font(.system(size: 22, weight: .bold))
                        Text("Overview of your assigned tasks")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)

                    // MARK: - Dashboard Cards
                    HStack(spacing: 12) {
                        dashboardCard(
                            value: "3",
                            title: "High Priority",
                            icon: "exclamationmark.triangle.fill",
                            color: .red
                        )

                        dashboardCard(
                            value: "95%",
                            title: "SLA Met",
                            icon: "clock.fill",
                            color: .orange
                        )
                    }
                    .padding(.horizontal, 20)

                    // MARK: - Segmented Tabs
                    HStack(spacing: 8) {
                        ForEach(tabs, id: \.self) { tab in
                            Button {
                                selectedTab = tab
                                if tab == "Team Unassigned" {
                                    navigateToTicket = true
                                }
                                if tab == "Resolved" {
                                    navigateToInsights = true
                                }
                            } label: {
                                Text(tab)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(selectedTab == tab ? .white : .black)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 12)
                                    .background(
                                        selectedTab == tab ? Color.black : Color.gray.opacity(0.15)
                                    )
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding(.horizontal, 20)

                    // MARK: - Priority Tickets
                    Text("Priority Tickets")
                        .font(.system(size: 18, weight: .semibold))
                        .padding(.horizontal, 20)

                    VStack(spacing: 12) {
                        Button {
                            navigateToTicket = true
                        } label: {
                            ticketRow(
                                id: "#INC-992",
                                title: "Server Downtime - HR Portal",
                                time: "10 mins ago"
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            navigateToTicket = true
                        } label: {
                            ticketRow(
                                id: "#INC-881",
                                title: "VPN Access Revoked",
                                time: "30 mins ago"
                            )
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)

        // MARK: - Navigation Destinations (STILL WORKS)
        .navigationDestination(isPresented: $navigateToTicket) {
            itTicketIDView()
        }
        .navigationDestination(isPresented: $navigateToInsights) {
            SupportAIInsightsView()
        }
        .navigationDestination(isPresented: $navigateToProfile) {
            ITProfileView()
        }
    }
}

    // MARK: - Dashboard Card
    private func dashboardCard(
        value: String,
        title: String,
        icon: String,
        color: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(value)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(color)
                Spacer()
                Image(systemName: icon)
                    .foregroundColor(color)
            }

            Text(title)
                .font(.system(size: 13))
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.gray.opacity(0.08))
        .cornerRadius(12)
    }

    // MARK: - Ticket Row
    private func ticketRow(
        id: String,
        title: String,
        time: String
    ) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(id)
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
                Text(title)
                    .font(.system(size: 15, weight: .medium))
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
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }

    // MARK: - Bottom Tab Item
    private func tabItem(
        icon: String,
        title: String,
        active: Bool = false
    ) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundColor(active ? .blue : .gray)
            Text(title)
                .font(.system(size: 11))
                .foregroundColor(active ? .blue : .gray)
        }
    }


#Preview {
    @State var path = NavigationPath()
    SupportDashboardView(path: $path)
}
