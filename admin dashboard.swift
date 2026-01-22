import SwiftUI

struct AdminDashboardView: View {

    @Binding var path: NavigationPath
    @StateObject private var viewModel = AdminDashboardViewModel()
   

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // MARK: - Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("System Overview")
                        .font(.system(size: 22, weight: .bold))

                    Text("Admin Control Panel")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // MARK: - Stats Cards
                HStack(spacing: 12) {

                    statCard(
                        icon: "chart.bar.fill",
                        iconColor: .blue,
                        value: viewModel.dashboardData?.totalTickets.description ?? "0",
                        title: "Total\nTickets"
                    )

                    statCard(
                        icon: "person.2.fill",
                        iconColor: .green,
                        value: viewModel.dashboardData?.totalUsers.description ?? "0",
                        title: "Active\nUsers"
                    )

                    statCard(
                        icon: "exclamationmark.triangle.fill",
                        iconColor: .red,
                        value: viewModel.dashboardData?.slaBreached.description ?? "0",
                        title: "SLA\nBreaches"
                    )
                }
                .padding(.horizontal, 20)

                // MARK: - Management Modules
                Text("Management Modules")
                    .font(.system(size: 18, weight: .semibold))
                    .padding(.horizontal, 20)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 16),
                        GridItem(.flexible(), spacing: 16)
                    ],
                    spacing: 16
                ) {

                    NavigationLink { AdminAnalyticsView() } label: {
                        moduleCard(icon: "chart.bar", title: "Analytics")
                    }
                    .buttonStyle(.plain)

                    NavigationLink { AdminSLAMonitorView() } label: {
                        moduleCard(icon: "exclamationmark.triangle", title: "SLA\nMonitor")
                    }
                    .buttonStyle(.plain)

                    NavigationLink { AdminUsersView() } label: {
                        moduleCard(icon: "person.2", title: "Users")
                    }
                    .buttonStyle(.plain)

                    NavigationLink { AdminConfigView(path: $path) } label: {
                        moduleCard(icon: "gearshape", title: "Config")
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal, 20)

                // MARK: - System Health
                systemHealthView
                    .padding(.horizontal, 20)
            }
            .padding(.bottom, 24)
        }
        .background(Color.white)
        .onAppear {
            viewModel.fetchDashboardData { success, message in
                if !success {
                    // Handle error, maybe show alert
                }
            }
        }
    }

    // MARK: - System Health View
    private var systemHealthView: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack {
                Text("System Health")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)

                Spacer()

                Text("HEALTHY")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.green)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.green.opacity(0.2))
                    .cornerRadius(10)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Database Load")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.system(size: 13))

                ProgressView(value: 0.24)
                    .tint(.green)

                Text("24%")
                    .foregroundColor(.white.opacity(0.7))
                    .font(.system(size: 12))
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("AI API Latency")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.system(size: 13))

                ProgressView(value: 0.6)
                    .tint(.blue)

                Text("120ms")
                    .foregroundColor(.white.opacity(0.7))
                    .font(.system(size: 12))
            }
        }
        .padding()
        .background(
            LinearGradient(
                colors: [Color.black.opacity(0.9), Color.black.opacity(0.7)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(16)
    }

    // MARK: - Stat Card
    private func statCard(
        icon: String,
        iconColor: Color,
        value: String,
        title: String
    ) -> some View {

        VStack(spacing: 10) {
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .padding(10)
                .background(iconColor.opacity(0.15))
                .cornerRadius(10)

            Text(value)
                .font(.system(size: 18, weight: .bold))

            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }

    // MARK: - Module Card
    private func moduleCard(icon: String, title: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.black)
                .padding(10)
                .background(Color.gray.opacity(0.15))
                .cornerRadius(10)

            Text(title)
                .font(.system(size: 14, weight: .medium))
        }
        .frame(maxWidth: .infinity, minHeight: 72)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }
}

#Preview {
    @State var path = NavigationPath()
    AdminDashboardView(path: $path)
}
