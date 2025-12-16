//
//  SwiftUI_Coordinator_DemoApp.swift
//  SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import SwiftUI

@main
struct SwiftUI_Coordinator_DemoApp: App {
    
    @StateObject private var appCoordinator = AppCoordinator.shared
    @StateObject private var authCoordinator = AuthCoordinator()
    
    var body: some Scene {
        WindowGroup {
            switch appCoordinator.root {
            case .auth:
                NavigationStack(path: $authCoordinator.path) {
                    authCoordinator.rootView
                        .navigationDestination(for: AuthCoordinator.AuthRoutes.self) {
                            authCoordinator.build($0).environmentObject(authCoordinator) }
                }
                .sheet(item: $authCoordinator.presentedSheet, onDismiss: { authCoordinator.dismissSheet() }) {
                    authCoordinator.build($0).environmentObject(authCoordinator)
                }
                .fullScreenCover(item: $authCoordinator.presentedFullScreen, onDismiss: { authCoordinator.dismissFullScreen() }) {
                    authCoordinator.build($0).environmentObject(authCoordinator)
                }
                
            case .main:
                TabBarView()
            }
        }
    }
}
