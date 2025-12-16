//
//  ProfileUseCase.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

protocol ProfileUseCaseProtocol {
    
}

struct ProfileUseCase: ProfileUseCaseProtocol {
    
    private let repository: ProfileRepositoryInterface
    
    init(repository: ProfileRepositoryInterface) {
        self.repository = repository
    }
}
