//
//  TabBarView.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//


import SwiftUI

struct TabBarView: View {
    
    //MARK: Variables Declaration
    @StateObject private var tabBarCoordinator = TabBarCoordinator.shared
    @StateObject private var homeCoordinator: HomeCoordinator = HomeCoordinator()
    @StateObject private var profileCoordinator: ProfileCoordinator = ProfileCoordinator()
    
    var body: some View {
        TabView(selection: $tabBarCoordinator.selectedTab) {
            homeTab
            profileTab
        }
    }
    
    private var homeTab: some View {
        NavigationStack(path: $homeCoordinator.path) {
            homeCoordinator.rootView
                .navigationDestination(for: HomeCoordinator.HomeRoutes.self) { homeCoordinator.build($0) }
        }
        .sheet(item: $homeCoordinator.presentedSheet, onDismiss: { homeCoordinator.dismissSheet() }) { homeCoordinator.build($0).environmentObject(homeCoordinator) }
        .fullScreenCover(item: $homeCoordinator.presentedFullScreen, onDismiss: { homeCoordinator.dismissFullScreen() }) { homeCoordinator.build($0).environmentObject(homeCoordinator) }
        .tag(TabBarCoordinator.Tab.home)
        .tabItem {
            Image(systemName: "house.fill")
            Text("Home")
        }
    }
    
    private var profileTab: some View {
        NavigationStack(path: $profileCoordinator.path) {
            profileCoordinator.rootView
                .navigationDestination(for: ProfileCoordinator.ProfileRoutes.self) { profileCoordinator.build($0) }
        }
        .sheet(item: $profileCoordinator.presentedSheet, onDismiss: { profileCoordinator.dismissSheet() }) { profileCoordinator.build($0).environmentObject(profileCoordinator) }
        .fullScreenCover(item: $profileCoordinator.presentedFullScreen, onDismiss: { profileCoordinator.dismissFullScreen() }) { profileCoordinator.build($0).environmentObject(profileCoordinator) }
        .tag(TabBarCoordinator.Tab.profile)
        .tabItem {
            Image(systemName: "person.fill")
            Text("Profile")
        }
    }
}
