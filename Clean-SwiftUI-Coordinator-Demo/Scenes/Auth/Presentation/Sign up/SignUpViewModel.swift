//
//  SignUpViewModel.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

final class SignUpViewModel: ObservableObject {
    
    //MARK: Variables Declaration
    private let useCase: SignUpUseCaseProtocol
    weak var coordinator: AuthCoordinator?
    //MARK: Initialization
    init(useCase: SignUpUseCaseProtocol, coordinator: AuthCoordinator) {
        self.useCase = useCase
        self.coordinator = coordinator
    }
    
    //MARK: Sign Up
    func signUp(name: String, email: String, password: String) {
        Task { @MainActor in
            do {
                let result = try await useCase.signUp(name: name, email: email, password: password)
                coordinator?.presentSheet(.successfulSignSheet(message: result.message))
            } catch {
                print("error: \(error.localizedDescription)")
            }
        }
    }
}
