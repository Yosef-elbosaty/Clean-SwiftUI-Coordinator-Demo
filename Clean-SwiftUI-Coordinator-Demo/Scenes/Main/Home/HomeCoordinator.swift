//
//  HomeCoordinator.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation
import SwiftUI

final class HomeCoordinator: Coordinator {
    typealias Route = HomeRoutes
    
    enum HomeRoutes: Hashable, Identifiable, Equatable {
        case home
        
        var id: String {
            String(describing: self)
        }
        
        func hash(into hasher: inout Hasher) {
            hasher.combine(id)
        }
        
        static func == (lhs: HomeCoordinator.HomeRoutes, rhs: HomeCoordinator.HomeRoutes) -> Bool {
            return lhs.id == rhs.id
        }
    }
    
    @Published var path: NavigationPath = NavigationPath()
    @Published var presentedSheet: Route?
    @Published var presentedFullScreen: Route?
    
    var rootView: AnyView {
        AnyView(
            createHomeView()
        )
    }
    
    func build(_ route: HomeRoutes) -> AnyView {
        switch route {
        case .home:
            AnyView(
                createHomeView()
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
    
    private func createHomeView() -> some View {
        let repository = HomeRepository()
        let useCase = HomeUseCase(repository: repository)
        let viewModel = HomeViewModel(useCase: useCase)
        return HomeView(homeVM: viewModel).environmentObject(self)
    }
}
