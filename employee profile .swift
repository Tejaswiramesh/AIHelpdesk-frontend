import SwiftUI

struct EmployeeProfileView: View {

    @State private var showLogoutAlert = false
    @StateObject private var viewModel = EmployeeProfileViewModel()

    var body: some View {

        VStack(spacing: 0) {

                ScrollView {
                    VStack(spacing: 24) {

                        // Header
                        HStack {
                            Spacer()
                            Text("Profile")
                                .font(.system(size: 18, weight: .semibold))
                            Spacer()
                        }
                        .padding(.top, 16)

                        // Profile Info
                        VStack(spacing: 12) {
                            Circle()
                                .fill(Color.blue.opacity(0.8))
                                .frame(width: 72, height: 72)
                                .overlay(
                                    Text(viewModel.profile?.name.prefix(2).uppercased() ?? "U")
                                        .font(.system(size: 26, weight: .semibold))
                                        .foregroundColor(.white)
                                )

                            Text(viewModel.profile?.name ?? "Loading...")
                                .font(.system(size: 18, weight: .semibold))

                            Text("\(viewModel.profile?.role ?? "") • ID: \(viewModel.profile?.id ?? 0)")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        }

                        // Options
                        VStack(spacing: 14) {

                            NavigationLink {
                                EmployeeNotificationsView()
                            } label: {
                                profileRow(title: "Notifications", trailing: "On")
                            }

                            NavigationLink {
                                SettingsAlertsView()
                            } label: {
                                profileRow(title: "Security")
                            }

                            NavigationLink {
                                EmployeeTicketAssignedView()
                            } label: {
                                profileRow(title: "Ticket Assigned")
                            }

                            NavigationLink {
                                EmployeeTicketInProgressView()
                            } label: {
                                profileRow(title: "Ticket Progress")
                            }

                            NavigationLink {
                                TicketResolutionView()
                            } label: {
                                profileRow(title: "Ticket Updates")
                            }

                            // ✅ LOGOUT (confirmation)
                            Button {
                                showLogoutAlert = true
                            } label: {
                                HStack {
                                    Image(systemName: "arrow.backward.square")
                                        .foregroundColor(.red)

                                    Text("Logout")
                                        .foregroundColor(.red)
                                        .font(.system(size: 16, weight: .medium))

                                    Spacer()
                                }
                                .padding()
                                .background(Color.red.opacity(0.08))
                                .cornerRadius(14)
                            }
                        }
                        .padding(.horizontal, 24)

                        Spacer(minLength: 30)
                    }
                }
            
            .background(Color.white)
            .navigationBarHidden(true)
            .onAppear {
                viewModel.fetchProfile(userId: 1) { success, message in
                    if !success {
                        // Handle error
                    }
                }
            }
            .alert("Logout", isPresented: $showLogoutAlert) {
                Button("Logout", role: .destructive) {
                    NotificationCenter.default.post(name: Notification.Name("LogoutRequested"), object: nil)
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to logout?")
            }
        }
    }

    // Components
    private func profileRow(title: String, trailing: String? = nil) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 16))
            Spacer()
            if let trailing {
                Text(trailing)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.gray.opacity(0.15))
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
