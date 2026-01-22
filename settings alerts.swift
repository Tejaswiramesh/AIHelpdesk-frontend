import SwiftUI

struct SettingsAlertsView: View {

    @State private var emailAlertsEnabled = true
    @State private var emailAddress = "aruna@gmail.com"

    @State private var smsAlertsEnabled = false
    @State private var smsHighPriorityOnly = true

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Spacer()
                Text("Alert Channels")
                    .font(.system(size: 18, weight: .semibold))
                Spacer()
            }
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Email Alerts
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Email Alerts")
                            .font(.system(size: 16, weight: .semibold))

                        VStack(spacing: 12) {
                            Toggle("Enable Email Notifications", isOn: $emailAlertsEnabled)

                            TextField("Email Address", text: $emailAddress)
                                .disabled(!emailAlertsEnabled)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                )
                                .opacity(emailAlertsEnabled ? 1 : 0.5)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(16)
                    }

                    // MARK: - SMS Alerts
                    VStack(alignment: .leading, spacing: 16) {
                        Text("SMS Alerts")
                            .font(.system(size: 16, weight: .semibold))

                        VStack(spacing: 12) {
                            Toggle("Enable SMS Notifications", isOn: $smsAlertsEnabled)

                            Toggle("Only for High Priority", isOn: $smsHighPriorityOnly)
                                .disabled(!smsAlertsEnabled)
                                .opacity(smsAlertsEnabled ? 1 : 0.5)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(16)
                    }

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }
        }
        .background(Color.white)
       
        .navigationBarTitleDisplayMode(.inline)

    }
}

#Preview {
    SettingsAlertsView()
}
