import SwiftUI

struct EmployeeTicketAssignedView: View {

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header
            HStack {
                Spacer()
                Text("Status Update")
                    .font(.system(size: 18, weight: .semibold))
                Spacer()
            }
            .padding(.top, 16)

            // Status Icon
            Circle()
                .fill(Color.blue.opacity(0.12))
                .frame(width: 80, height: 80)
                .overlay(
                    Image(systemName: "person.crop.circle.badge.checkmark")
                        .font(.system(size: 32))
                        .foregroundColor(.blue)
                )
                .padding(.top, 16)

            Text("Ticket Assigned")
                .font(.system(size: 18, weight: .semibold))
                .padding(.top, 16)

            Text("Your ticket has been assigned to an agent.")
                .font(.system(size: 14))
                .foregroundColor(.gray)
                .padding(.top, 4)

            VStack(spacing: 16) {

                HStack(spacing: 12) {
                    Circle()
                        .fill(Color.gray.opacity(0.2))
                        .frame(width: 44, height: 44)
                        .overlay(
                            Text("RS")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.gray)
                        )

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Rahul Sharma")
                            .font(.system(size: 15, weight: .semibold))

                        Text("Senior IT Support")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }

                Divider()

                HStack {
                    Text("Est. Resolution")
                        .font(.system(size: 13))
                        .foregroundColor(.gray)

                    Spacer()

                    Text("4 Hours")
                        .font(.system(size: 14, weight: .semibold))
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )
            .padding(.horizontal, 24)
            .padding(.top, 24)

            Spacer()
        }
        .background(Color.white)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    EmployeeTicketAssignedView()
}
