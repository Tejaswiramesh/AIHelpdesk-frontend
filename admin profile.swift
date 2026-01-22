import SwiftUI

struct AdminProfileView: View {

    @State private var showLogoutAlert = false

    var body: some View {
        VStack(spacing: 0) {

                // MARK: - Header
                Text("Profile")
                    .font(.system(size: 18, weight: .semibold))
                    .padding(.top, 16)

                ScrollView {
                    VStack(spacing: 24) {

                        // MARK: - Profile Info
                        VStack(spacing: 12) {

                            Circle()
                                .fill(Color.blue)
                                .frame(width: 60, height: 60)
                                .overlay(
                                    Text("PS")
                                        .font(.system(size: 20, weight: .semibold))
                                        .foregroundColor(.white)
                                )

                            Text("Priya Singh")
                                .font(.system(size: 17, weight: .semibold))

                            Text("Senior Engineer • EMP4492")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 20)

                        // MARK: - Profile Options
                        VStack(spacing: 12) {

                            // ✅ NOTIFICATIONS NAVIGATION
                            NavigationLink {
                                AdminNotificationsView()
                            } label: {
                                profileRow(title: "Notifications", trailing: "On")
                            }
                            .buttonStyle(.plain)

                            // Security
                            NavigationLink {
                                SettingsAlertsView()
                            } label: {
                                profileRow(title: "Security")
                            }
                            .buttonStyle(.plain)

                            // Ticket Assigned
                            NavigationLink {
                                EmployeeTicketAssignedView()
                            } label: {
                                profileRow(title: "Ticket Assigned")
                            }
                            .buttonStyle(.plain)

                            // Ticket Progress
                            NavigationLink {
                                EmployeeTicketInProgressView()
                            } label: {
                                profileRow(title: "Ticket Progress")
                            }
                            .buttonStyle(.plain)

                            // ✅ LOGOUT (show confirmation alert)
                            Button {
                                showLogoutAlert = true
                            } label: {
                                HStack {
                                    Image(systemName: "arrow.right.square")
                                        .foregroundColor(.red)

                                    Text("Logout")
                                        .foregroundColor(.red)
                                        .font(.system(size: 15, weight: .medium))

                                    Spacer()
                                }
                                .padding()
                                .background(Color.red.opacity(0.08))
                                .cornerRadius(14)
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal, 20)

                        Spacer(minLength: 40)
                    }
                }
                .background(Color.white)
            }
            .background(Color.white)
            .navigationBarHidden(true) // keep custom header
            .alert("Logout", isPresented: $showLogoutAlert) {
                Button("Logout", role: .destructive) {
                    // Post a notification so the app's root can handle real logout (clear tokens, show login)
                    NotificationCenter.default.post(name: Notification.Name("LogoutRequested"), object: nil)
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to logout?")
            }
        
    }

    // MARK: - Profile Row
    private func profileRow(title: String, trailing: String? = nil) -> some View {
        HStack {

            Text(title)
                .font(.system(size: 15))

            Spacer()

            if let trailing = trailing {
                Text(trailing)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            } else {
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .cornerRadius(14)
    }
}

#Preview {
    AdminProfileView()
}
