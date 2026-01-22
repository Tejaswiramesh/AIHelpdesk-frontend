import SwiftUI

struct OnboardingView: View {

    @State private var currentPage = 0
    // ✅ trigger
    
    @Binding var path:NavigationPath

    var body: some View {
        VStack {

            TabView(selection: $currentPage) {

                onboardingScreen(
                    image: "desktopcomputer",
                    title: "Centralized IT Helpdesk",
                    description: """
A single, unified platform for all your IT issues.
Track, manage, and resolve tickets efficiently
from one place.
""",
                    pageIndex: 0
                )
                .tag(0)

                onboardingScreen(
                    image: "chart.pie",
                    title: "Meet Bujji",
                    description: """
Experience faster resolution with Bujji, your
intelligent IT assistant. Smart categorization
and instant solutions for common problems.
""",
                    pageIndex: 1
                )
                .tag(1)

                onboardingScreen(
                    image: "lock",
                    title: "Secure & Reliable",
                    description: """
Enterprise-grade security for your IT
operations. Your data and infrastructure
are protected 24/7.
""",
                    pageIndex: 2
                )
                .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        }
        .background(Color.white)
        
    }

    // MARK: - Reusable Screen
    private func onboardingScreen(
        image: String,
        title: String,
        description: String,
        pageIndex: Int
    ) -> some View {

        VStack {

            Spacer()

            RoundedRectangle(cornerRadius: 16)
                .fill(Color.blue.opacity(0.06))
                .frame(height: 260)
                .overlay(
                    Image(systemName: image)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 90, height: 90)
                        .foregroundColor(.black.opacity(0.7))
                )
                .padding(.horizontal, 24)

            Text(title)
                .font(.system(size: 22, weight: .bold))
                .padding(.top, 28)

            Text(description)
                .font(.system(size: 15))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.top, 8)
                .padding(.horizontal, 32)

            // Page Indicator
            HStack(spacing: 8) {
                ForEach(0..<3) { index in
                    Circle()
                        .fill(index == currentPage ? Color.blue : Color.gray.opacity(0.3))
                        .frame(width: 8, height: 8)
                }
            }
            .padding(.top, 24)

            Spacer()
           
            // ✅ NEXT / GET STARTED BUTTON
            Button(action: {
                if currentPage < 2 {
                    withAnimation {
                        currentPage += 1
                    }
                } else {
                    path.append(AppRoute.terms)
                }
            }) {
                Text(currentPage == 2 ? "Get Started" : "Next")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 24)

            // ✅ SKIP
            Button("Skip") {
                path.append(AppRoute.terms)
            }
            .font(.system(size: 15))
            .foregroundColor(.gray)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
    }
}

#Preview {
    @State var path = NavigationPath()
    OnboardingView(path: $path)
}
