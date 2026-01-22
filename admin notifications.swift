import SwiftUI

// MARK: - Admin Notifications Screen
struct AdminNotificationsView: View {

    @Environment(\.dismiss) private var dismiss

    // Toggle states
    @State private var ticketUpdates = true
    @State private var newAssignments = true
    @State private var slaAlerts = true
    @State private var systemAnnouncements = true

    var body: some View {
        VStack(spacing: 16) {

            // MARK: - Custom Header with Back Button
            HStack {

                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)
                }

                Spacer()

                Text("Notifications")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()

                // Alignment placeholder
                Color.clear
                    .frame(width: 20, height: 20)
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            // MARK: - Notification Settings
            VStack(spacing: 12) {

                AdminNotificationToggle(
                    title: "Ticket Updates",
                    subtitle: "Status changes and comments",
                    isOn: $ticketUpdates
                )

                AdminNotificationToggle(
                    title: "New Assignments",
                    subtitle: "When a ticket is assigned to you",
                    isOn: $newAssignments
                )

                AdminNotificationToggle(
                    title: "SLA Alerts",
                    subtitle: "Warnings about breach deadlines",
                    isOn: $slaAlerts
                )

                AdminNotificationToggle(
                    title: "System Announcements",
                    subtitle: "Maintenance and downtime",
                    isOn: $systemAnnouncements
                )
            }
            .padding(.horizontal)

            Spacer()
        }
        .background(Color.white)
        .navigationBarHidden(true)
    }
}

//////////////////////////////////////////////////////////////
// MARK: - Notification Toggle Row (SAME FILE)
//////////////////////////////////////////////////////////////

struct AdminNotificationToggle: View {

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

//////////////////////////////////////////////////////////////
// MARK: - Preview
//////////////////////////////////////////////////////////////

#Preview {
  
        AdminNotificationsView()
    
}
