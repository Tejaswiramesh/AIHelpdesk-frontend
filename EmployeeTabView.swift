//
//  EmployeeTabView.swift
//  AIDesk360
//
//  Created by sai tejaswini on 26/12/25.
//


import SwiftUI

struct EmployeeTabView: View {

    @State private var selectedTab: AppTab = .home
    @Binding var path: NavigationPath

    var body: some View {
        TabView(selection: $selectedTab) {

            EmployeeDashboardView(path: $path)
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            
            .tag(AppTab.knowledge)
                ChatBotView()
            .tabItem {
                Image(systemName: "questionmark.circle")
                Text("Help")
            }
            .tag(AppTab.help)
            EmployeeProfileView()
            .tabItem {
                Image(systemName: "person")
                Text("Profile")
            }
            .tag(AppTab.profile)
        }
        .navigationBarBackButtonHidden(true)
    }
}
