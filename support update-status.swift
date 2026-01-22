import SwiftUI

struct SupportUpdateStatusView: View {

    @State private var selectedStatus: String = "In Progress"
    @State private var internalNotes: String = ""
    @State private var notifyCustomer: Bool = true

    let statusOptions = [
        "Open",
        "In Progress",
        "Resolved",
        "Closed"
    ]

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                
                Spacer()

                Text("Update Status")
                    .font(.system(size: 18, weight: .semibold))

                Spacer()

            }
            .padding(.horizontal, 20)
            .padding(.top, 16)

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - New Status
                    VStack(alignment: .leading, spacing: 8) {
                        Text("New Status")
                            .font(.system(size: 14, weight: .medium))

                        Picker("Select Status", selection: $selectedStatus) {
                            ForEach(statusOptions, id: \.self) { status in
                                Text(status).tag(status)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .padding(.horizontal)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    }

                    // MARK: - Internal Notes
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Internal Notes")
                            .font(.system(size: 14, weight: .medium))

                        TextEditor(text: $internalNotes)
                            .frame(height: 120)
                            .padding(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            .overlay(
                                Group {
                                    if internalNotes.isEmpty {
                                        Text("Add technical notes...")
                                            .foregroundColor(.gray.opacity(0.6))
                                            .padding(.horizontal, 14)
                                            .padding(.top, 14)
                                    }
                                },
                                alignment: .topLeading
                            )
                    }

                    // MARK: - Notify Customer
                    Toggle(isOn: $notifyCustomer) {
                        Text("Notify Customer via Email")
                            .font(.system(size: 14))
                    }
                    .toggleStyle(CheckboxToggleStyle())
                }
                .padding(.horizontal, 20)
                .padding(.top, 24)
            }

            // MARK: - Update Button
            Button(action: {
                // TODO: Update ticket action
            }) {
                Text("Update Ticket")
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

#Preview {
    SupportUpdateStatusView()
}
struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button(action: {
            configuration.isOn.toggle()
        }) {
            HStack {
                Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                    .foregroundColor(configuration.isOn ? .blue : .gray)
                configuration.label
            }
        }
    }
}
