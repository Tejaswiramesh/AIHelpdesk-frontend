

import SwiftUI

// MARK: - Employee Notifications Screen
struct NotificationsView: View {

    // Toggle states
    @State private var ticketUpdates = true
    @State private var newAssignments = true
    @State private var slaAlerts = true
    @State private var systemAnnouncements = true

    var body: some View {
        VStack(spacing: 16) {

            // 🔹 Custom Header (CENTERED, NO BACK BUTTON)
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
                    title: "New Assignments",
                    subtitle: "When a ticket is assigned to you",
                    isOn: $newAssignments
                )

                NotificationToggleRow(
                    title: "SLA Alerts",
                    subtitle: "Warnings about breach deadlines",
                    isOn: $slaAlerts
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
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Notification Toggle Row
struct NotificationToggle: View {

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
    NotificationsView()
}
