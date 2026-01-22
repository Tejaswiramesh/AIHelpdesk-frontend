import SwiftUI

struct AICategoryView: View {

    // ✅ Central navigation control
    @Binding var path: NavigationPath

    var body: some View {

        VStack(spacing: 0) {

            Spacer().frame(height: 40)

            // MARK: - AI Icon
            Circle()
                .fill(Color.purple.opacity(0.15))
                .frame(width: 64, height: 64)
                .overlay(
                    Image(systemName: "sparkles")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.purple)
                )

            Spacer().frame(height: 20)

            Text("Bujji Analysis Complete")
                .font(.system(size: 22, weight: .bold))

            Spacer().frame(height: 8)

            Text("I've analyzed your issue description.")
                .font(.system(size: 15))
                .foregroundColor(.gray)

            Spacer().frame(height: 32)

            // MARK: - Detected Category Card
            VStack(spacing: 12) {

                Text("Detected Category")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)

                Text("Hardware / Peripherals")
                    .font(.system(size: 18, weight: .semibold))

                HStack(spacing: 6) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)

                    Text("98% Confidence")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.green)
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.2))
            )
            .padding(.horizontal, 24)

            Spacer().frame(height: 32)

            // MARK: - Confirm Category → AI Priority
            Button {
                path.append(AppRoute.aiPriority)   // ✅ CORRECT NAVIGATION (fully-qualified to avoid inference error)
            } label: {
                Text("Confirm Category")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)

            Spacer().frame(height: 14)

            // MARK: - Change Category Manually
            Button {
                // Navigate explicitly to the Raise Ticket form
                path.append(AppRoute.raiseTicket)
            } label: {
                Text("Change Category manually")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .background(Color.white)
        .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    AICategoryView(path: .constant(NavigationPath()))
}
