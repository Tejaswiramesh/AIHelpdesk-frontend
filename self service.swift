import SwiftUI

struct SelfServiceView: View {

    @Binding var path: NavigationPath

    enum Destination: Hashable {
        case password, email, vpn
    }

    @State private var destination: Destination?
    @State private var isNavigating: Bool = false

    var body: some View {

        VStack(spacing: 0) {

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Header
                    HStack(spacing: 12) {
                        Color.clear
                            .frame(width: 20, height: 20)

                        Spacer()

                        Text("Bujji Support")
                            .font(.system(size: 18, weight: .semibold))

                        Spacer()
                    }
                    .padding(.top, 16)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Instant Help with Bujji")
                            .font(.system(size: 22, weight: .bold))
                        Text("Solve common issues instantly with Bujji’s guided assistance.")
                            .font(.system(size: 15))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 24)

                    VStack(spacing: 16) {

                        Button {
                            destination = .password
                            isNavigating = true
                        } label: {
                            serviceCard(
                                icon: "lock.fill",
                                iconColor: .blue,
                                bgColor: Color.blue.opacity(0.15),
                                title: "Password Reset"
                            )
                        }

                        Button {
                            destination = .vpn
                            isNavigating = true
                        } label: {
                            serviceCard(
                                icon: "wifi",
                                iconColor: .purple,
                                bgColor: Color.purple.opacity(0.15),
                                title: "VPN Issues"
                            )
                        }

                        Button {
                            destination = .email
                            isNavigating = true
                        } label: {
                            serviceCard(
                                icon: "envelope.fill",
                                iconColor: .orange,
                                bgColor: Color.orange.opacity(0.15),
                                title: "Email Access"
                            )
                        }
                    }
                    .padding(.horizontal, 24)
                }
            }

            // 🔹 iOS 16–compatible navigation
            NavigationLink(
                destination: destinationView(),
                isActive: $isNavigating
            ) {
                EmptyView()
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    // MARK: - Destination Resolver
    @ViewBuilder
    private func destinationView() -> some View {
        switch destination {
        case .password:
            SelfServicePasswordView()
        case .email:
            SelfServiceEmailView()
        case .vpn:
            SelfServiceVPNView()
        case .none:
            EmptyView()
        }
    }

    // MARK: - Service Card
    private func serviceCard(
        icon: String,
        iconColor: Color,
        bgColor: Color,
        title: String
    ) -> some View {

        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(bgColor)
                    .frame(width: 44, height: 44)
                Image(systemName: icon)
                    .foregroundColor(iconColor)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                Text("Automated resolution")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }
}

#Preview {
    @State var path = NavigationPath()
    NavigationStack {
        SelfServiceView(path: $path)
    }
}
