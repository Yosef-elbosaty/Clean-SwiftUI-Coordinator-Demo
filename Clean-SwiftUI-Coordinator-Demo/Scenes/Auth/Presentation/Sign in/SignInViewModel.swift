//
//  SignInViewModel.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation

final class SignInViewModel: ObservableObject {
    
    //MARK: Variables Declaration
    private let useCase: SignInUseCaseProtocol
    weak var coordinator: AuthCoordinator?
    
    //MARK: Initialization
    init(useCase: SignInUseCaseProtocol, coordinator: AuthCoordinator) {
        self.useCase = useCase
        self.coordinator = coordinator
    }
    
    //MARK: Sign In
    func signIn(email: String, password: String) {
        Task { @MainActor in
            do {
                let result = try await useCase.signIn(email: email, password: password)
                coordinator?.presentSheet(.successfulSignSheet(message: result.message))
            } catch {
                print("error: \(error.localizedDescription)")
            }
        }
    }
}
