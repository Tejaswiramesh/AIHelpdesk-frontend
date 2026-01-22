import SwiftUI

// MARK: - Employee Notifications Screen
struct EmployeeNotificationsView: View {

    // MARK: - Toggle States
    @State private var ticketUpdates = true
    @State private var emailNotifications = true   // ✅ FIXED
    @State private var slaAlerts = true
    @State private var systemAnnouncements = true

    var body: some View {
        VStack(spacing: 16) {

            // 🔹 Header (CENTERED)
            Text("Notifications")
                .font(.system(size: 18, weight: .semibold))
                .padding(.top, 16)

            // 🔹 Notification Settings
            VStack(spacing: 12) {

                NotificationToggleRow(
                    title: "Ticket Updates",
                    subtitle: "Status changes and comments",
                    isOn: $ticketUpdates
                )

                NotificationToggleRow(
                    title: "Email",
                    subtitle: "Email notifications",
                    isOn: $emailNotifications   // ✅ FIXED
                )

                NotificationToggleRow(
                    title: "System Announcements",
                    subtitle: "Maintenance and downtime",
                    isOn: $systemAnnouncements
                )
            }
            .padding(.horizontal)

            Spacer()
        }
        .background(Color.white)
        .navigationBarTitleDisplayMode(.inline)   // ✅ KEEP BACK BUTTON
    }
}

// MARK: - Notification Toggle Row
struct NotificationToggleRow: View {

    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack {

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .medium))

                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .labelsHidden()
        }
        .padding()
        .background(Color.gray.opacity(0.08))
        .cornerRadius(12)
    }
}

#Preview {
    
        EmployeeNotificationsView()
    
}
