//
//  AdminTabView.swift
//  AIDesk360
//
//  Created by sai tejaswini on 26/12/25.
//


import SwiftUI



struct AdminTabView: View {
    
    @Binding var path:NavigationPath

        var body: some View {

            TabView {

                AdminDashboardView(path: $path)
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }

                ChatBotView()
                    .tabItem {
                        Image(systemName: "questionmark.circle")
                        Text("Help")
                    }
                    

                AdminProfileView()
                    .tabItem {
                        Image(systemName: "person")
                        Text("Profile")
                    }
            }
        }
    }
