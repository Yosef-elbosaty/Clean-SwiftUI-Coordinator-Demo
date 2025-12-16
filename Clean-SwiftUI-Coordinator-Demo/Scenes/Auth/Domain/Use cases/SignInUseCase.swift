//
//  SignInUseCase.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation

protocol SignInUseCaseProtocol {
    func signIn(email: String, password: String) async throws -> (message: String, data: AuthEntity)
}

struct SignInUseCase: SignInUseCaseProtocol {
    
    private let repository: SignInRepositoryInterface
    
    init(repository: SignInRepositoryInterface) {
        self.repository = repository
    }
    
    func signIn(email: String, password: String) async throws -> (message: String, data: AuthEntity) {
        do {
            return try await repository.signIn(email: email, password: password)
        } catch {
            throw error
        }
        
    }
}
