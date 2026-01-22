import SwiftUI

struct GetStartView: View {
    
    @Binding var path:NavigationPath

    var body: some View {
        VStack {

            Spacer()

            // App Icon
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.blue)
                    .frame(width: 90, height: 90)
                    .shadow(color: .black.opacity(0.15),
                            radius: 10, x: 0, y: 8)

                Image(systemName: "bolt.fill")
                    .font(.system(size: 36))
                    .foregroundColor(.white)
            }

            // Title
            Text("AIDesk360")
                .font(.system(size: 26, weight: .bold))
                .padding(.top, 24)

            Text("Ticketing Solution for IT Services")
                .font(.system(size: 16))
                .foregroundColor(.gray)
                .padding(.top, 4)

            Spacer()

            // Navigation
                            Button {
                                path.append(AppRoute.onboard)
                            } label: {
                                Text("Get Started")
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 54)
                                    .background(Color.blue)
                                    .cornerRadius(14)
                            }
                            .padding(.horizontal, 24)
                            .padding(.bottom, 30)
        }
        .background(Color.white)
        .ignoresSafeArea(edges: .bottom)
    }
}


