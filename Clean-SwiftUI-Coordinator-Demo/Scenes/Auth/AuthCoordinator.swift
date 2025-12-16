//
//  AuthCoordinator.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation
import SwiftUI

final class AuthCoordinator: NSObject, Coordinator {
    typealias Route = AuthRoutes
    
    enum AuthRoutes: Hashable, Identifiable, Equatable {
        case signIn
        case successfulSignSheet(message: String)
        case signUp
        
        var id: String {
            String(describing: self)
        }
        
        func hash(into hasher: inout Hasher) {
            hasher.combine(id)
        }
        
        static func == (lhs: AuthCoordinator.AuthRoutes, rhs: AuthCoordinator.AuthRoutes) -> Bool {
            return lhs.id == rhs.id
        }
    }
    @Published var path: NavigationPath = NavigationPath()
    @Published var presentedSheet: Route?
    @Published var presentedFullScreen: Route?
    
    var rootView: AnyView {
        AnyView(
            createSignInView()
        )
    }
    
    func build(_ route: AuthRoutes) -> AnyView {
        switch route {
        case .signIn:
            AnyView(
                createSignInView()
            )
            
        case .successfulSignSheet(let message):
            AnyView(
                SuccessfulSignSheet(message: message)
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
                    .presentationCornerRadius(25)
                    .onDisappear {
                        self.navigateToHome()
                    }
            )
            
        case .signUp:
            AnyView(
                createSignUpView()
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
    
    func navigateToHome() {
        path = NavigationPath()
        AppCoordinator.shared.setRoot(.main)
    }
    
    private func createSignInView() -> some View {
        let repository = SignInRepository()
        let useCase = SignInUseCase(repository: repository)
        let viewModel = SignInViewModel(useCase: useCase, coordinator: self)
        return SignInView(signInVM: viewModel)
            .environmentObject(self)
            .navigationBarHidden(false)
            .navigationTitle("Sign in")
            .navigationBarTitleDisplayMode(.inline)
    }
    
    private func createSignUpView() -> some View {
        let repository = SignUpRepository()
        let useCase = SignUpUseCase(repository: repository)
        let viewModel = SignUpViewModel(useCase: useCase, coordinator: self)
        return SignUpView(signUpVM: viewModel)
            .environmentObject(self)
            .navigationTitle("Sign Up")
            .navigationBarTitleDisplayMode(.inline)
    }
    
}
