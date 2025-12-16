//
//  SignUpUseCase.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

protocol SignUpUseCaseProtocol {
    func signUp(name: String, email: String, password: String) async throws -> (message: String, data: AuthEntity)
}

struct SignUpUseCase: SignUpUseCaseProtocol {
    
    private let repository: SignUpRepositoryInterface
    
    init(repository: SignUpRepositoryInterface) {
        self.repository = repository
    }
    
    func signUp(name: String, email: String, password: String) async throws -> (message: String, data: AuthEntity) {
        do {
            return try await repository.signUp(name: name, email: email, password: password)
        } catch {
            throw error
        }
    }
}
