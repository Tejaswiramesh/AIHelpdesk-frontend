import SwiftUI

struct AIPriorityView: View {

    @Binding var path: NavigationPath


    var body: some View {
        VStack(spacing: 0) {

            Spacer().frame(height: 40)

            // MARK: - Priority Icon
            Circle()
                .fill(Color.orange.opacity(0.15))
                .frame(width: 64, height: 64)
                .overlay(
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.orange)
                )

            Spacer().frame(height: 20)

            Text("Priority Assigned")
                .font(.system(size: 22, weight: .bold))

            Spacer().frame(height: 8)

            Text("Based on impact and urgency.")
                .font(.system(size: 15))
                .foregroundColor(.gray)

            Spacer().frame(height: 32)

            VStack(spacing: 16) {

                Text("Assigned Priority")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)

                Text("Medium")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.orange)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Color.orange.opacity(0.15))
                    .cornerRadius(20)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Reasoning:")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.gray)

                    Text("Issue affects single user productivity but no critical business disruption detected.")
                        .font(.system(size: 14))
                }
                .padding()
                .background(Color.gray.opacity(0.08))
                .cornerRadius(12)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.2))
            )
            .padding(.horizontal, 24)

            Spacer().frame(height: 32)

            // MARK: - Submit Button
            Button {
                // ✅ API call here

                // 🔥 RESET NAVIGATION → DASHBOARD
                path = NavigationPath()
                path.append(AppRoute.employeedashboard)

            } label: {
                Text("Submit Ticket")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)

            Spacer()
        }
        .background(Color.white)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AIPriorityView(path: .constant(NavigationPath()))
    }
}
