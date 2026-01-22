import SwiftUI

struct SupportTabView: View {

    @State private var selectedTab: AppTab = .home
    @Binding var path: NavigationPath

    var body: some View {
        TabView(selection: $selectedTab) {

            // HOME
            SupportDashboardView(path: $path)
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            .tag(AppTab.home)

            // (Knowledge tab intentionally omitted for IT Support)

            // HELP
            SelfServiceView(path: $path)
            .tabItem {
                Image(systemName: "questionmark.circle")
                Text("Help")
            }
            .tag(AppTab.help)

            // PROFILE
            ITProfileView()
            .tabItem {
                Image(systemName: "person")
                Text("Profile")
            }
            .tag(AppTab.profile)
        }
        .navigationBarBackButtonHidden(true)
    }
}
