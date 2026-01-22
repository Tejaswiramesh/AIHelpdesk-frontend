import SwiftUI

struct ITProfileView: View {
    @State private var showLogoutAlert = false

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(spacing: 24) {

                    // MARK: - Profile Header
                    VStack(spacing: 12) {

                        Circle()
                            .fill(Color.gray.opacity(0.2))
                            .frame(width: 80, height: 80)
                            .overlay(
                                Image(systemName: "person.fill")
                                    .font(.system(size: 36))
                                    .foregroundColor(.gray)
                            )

                        Text("Harsha")
                            .font(.system(size: 18, weight: .semibold))

                        Text("IT Support")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)

                        Text("harshasai@gmail.com")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 24)

                    // MARK: - Profile Options
                    VStack(spacing: 12) {

                        // ✅ Notifications
                        NavigationLink {
                            NotificationsView()
                        } label: {
                            profileRow(
                                icon: "bell",
                                title: "Notifications",
                                color: .black
                            )
                        }
                        .buttonStyle(.plain)

                        // ✅ Settings → Alert Channels
                        NavigationLink {
                            SettingsAlertsView()
                        } label: {
                            profileRow(
                                icon: "gearshape",
                                title: "Settings",
                                color: .black
                            )
                        }
                        .buttonStyle(.plain)

                        Button {
                            showLogoutAlert = true
                        } label: {
                            profileRow(
                                icon: "arrow.right.square",
                                title: "Log out",
                                color: .red,
                                background: Color.red.opacity(0.1)
                            )
                        }
                        .buttonStyle(.plain)

                    }
                    .padding(.horizontal, 20)

                    Spacer(minLength: 40)
                }
            }
        }
        .background(Color.white)
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Logout", isPresented: $showLogoutAlert) {
            Button("Logout", role: .destructive) {
                NotificationCenter.default.post(name: Notification.Name("LogoutRequested"), object: nil)
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Are you sure you want to logout?")
        }
    }

    // MARK: - Profile Row
    private func profileRow(
        icon: String,
        title: String,
        color: Color,
        background: Color = Color.gray.opacity(0.08)
    ) -> some View {

        HStack(spacing: 16) {

            Image(systemName: icon)
                .foregroundColor(color)

            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(color)

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(background)
        .cornerRadius(14)
    }
}

#Preview {
        ITProfileView()
}
