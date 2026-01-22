import SwiftUI

struct SupportResolutionView: View {

    @Environment(\.dismiss) private var dismiss   // ✅ REQUIRED

    @State private var selectedResolutionCode: String = "Software Patch Applied"
    @State private var resolutionDescription: String = ""
    @State private var timeSpent: String = ""

    let resolutionCodes = [
        "Software Patch Applied",
        "Configuration Updated",
        "Hardware Replaced",
        "Issue Resolved Remotely",
        "Duplicate Ticket",
        "User Error"
    ]

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Spacer()
                Text("Close Ticket")
                    .font(.system(size: 18, weight: .semibold))
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    Text("Resolution Details")
                        .font(.system(size: 16, weight: .semibold))
                        .padding(.top, 12)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Resolution Code")
                            .font(.system(size: 14, weight: .medium))

                        Picker("Select Resolution Code", selection: $selectedResolutionCode) {
                            ForEach(resolutionCodes, id: \.self) { code in
                                Text(code)
                            }
                        }
                        .pickerStyle(.menu)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .padding(.horizontal)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Resolution Description")
                            .font(.system(size: 14, weight: .medium))

                        TextEditor(text: $resolutionDescription)
                            .frame(height: 120)
                            .padding(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Time Spent (Minutes)")
                            .font(.system(size: 14, weight: .medium))

                        TextField("e.g. 45", text: $timeSpent)
                            .keyboardType(.numberPad)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                    }

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }

            // ✅ CLOSE TICKET → NAVIGATE TO DASHBOARD
            Button(action: {
                // Ask root to navigate to the IT Dashboard
                NotificationCenter.default.post(name: Notification.Name("NavigateToITDashboard"), object: nil)
            }) {
                Text("Close Ticket")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
            }
        }
        .background(Color.white)
        .navigationBarHidden(true)
    }
}
