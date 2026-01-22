import SwiftUI

struct itTicketIDView: View {

    var body: some View {
        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: - Header
                    Text("Ticket #INC-992")
                        .font(.system(size: 16, weight: .semibold))
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 16)

                    // MARK: - Ticket Details
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Laptop Overheating and Shutting Down")
                            .font(.system(size: 22, weight: .bold))

                        Text("My laptop keeps overheating while running multiple apps and shuts down after 30 minutes.")
                            .font(.system(size: 15))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 24)

                    // MARK: - Meta
                    HStack(spacing: 16) {
                        Label("2 hours ago", systemImage: "clock")
                        Label("Hardware", systemImage: "wrench")
                    }
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                    .padding(.horizontal, 24)

                    Divider()

                    // MARK: - Status Timeline
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Status Timeline")
                            .font(.system(size: 18, weight: .semibold))

                        statusRow(
                            title: "Assigned to IT Support",
                            subtitle: "Rahul Sharma • 10 mins ago",
                            color: .blue
                        )

                        statusRow(
                            title: "Ticket Created",
                            subtitle: "Via Mobile App • 2 hours ago",
                            color: .green
                        )
                    }
                    .padding(.horizontal, 24)

                    // MARK: - IT Support Card
                    HStack(spacing: 12) {
                        Circle()
                            .fill(Color.blue.opacity(0.15))
                            .frame(width: 44, height: 44)
                            .overlay(
                                Text("RS")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.blue)
                            )

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Rahul Sharma")
                                .font(.system(size: 15, weight: .semibold))
                            Text("IT Support Specialist")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        }

                        Spacer()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.08))
                    .cornerRadius(14)
                    .padding(.horizontal, 24)
                }
            }

           
            
        }
        .background(Color.white)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func statusRow(title: String, subtitle: String, color: Color) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(color)
                .frame(width: 10, height: 10)
                .padding(.top, 4)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
        itTicketIDView()
}
