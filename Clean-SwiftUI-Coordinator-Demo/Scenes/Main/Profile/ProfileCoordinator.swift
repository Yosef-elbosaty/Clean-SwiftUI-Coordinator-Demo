//
//  ProfileCoordinator.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation
import SwiftUI

final class ProfileCoordinator: Coordinator {
    typealias Route = ProfileRoutes
    
    enum ProfileRoutes: Hashable, Identifiable, Equatable {
        case profile
        
        var id: String {
            String(describing: self)
        }
        
        func hash(into hasher: inout Hasher) {
            hasher.combine(id)
        }
        
        static func == (lhs: ProfileCoordinator.ProfileRoutes, rhs: ProfileCoordinator.ProfileRoutes) -> Bool {
            return lhs.id == rhs.id
        }
    }
    
    @Published var path: NavigationPath = NavigationPath()
    @Published var presentedSheet: Route?
    @Published var presentedFullScreen: Route?
    
    var rootView: AnyView {
        AnyView(
            createProfileView()
        )
    }
    
    func build(_ route: ProfileRoutes) -> AnyView {
        switch route {
        case .profile:
            AnyView(
                createProfileView()
            )
        }
        
    }
    
    func push(_ route: Route) {
        path.append(route)
    }
    
    func pop(to index: Int = 1) {
        path.removeLast(index)
    }
    
    func popToRoute(range: Range<Int>) {
        for index in range {
            pop(to: index)
        }
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func presentSheet(_ sheet: Route) {
        presentedSheet = sheet
    }
    
    func dismissSheet() {
        presentedSheet = nil
    }
    
    func presentFullScreen(_ cover: Route) {
        presentedFullScreen = cover
    }
    
    func dismissFullScreen() {
        presentedFullScreen = nil
    }
    
    func navigateToAuth() {
        path = NavigationPath()
        AppCoordinator.shared.setRoot(.auth)
        AppCoordinator.shared.clearPaths()
    }
    
    private func createProfileView() -> some View {
        let repository = ProfileRepository()
        let useCase = ProfileUseCase(repository: repository)
        let viewModel = ProfileViewModel(useCase: useCase)
        return ProfileView(profileVM: viewModel).environmentObject(self)
    }
}
