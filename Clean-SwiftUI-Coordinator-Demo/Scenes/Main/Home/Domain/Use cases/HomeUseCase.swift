//
//  HomeUseCase.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

protocol HomeUseCaseProtocol {
    
}

struct HomeUseCase: HomeUseCaseProtocol {
    
    private let repository: HomeRepositoryInterface
    
    init(repository: HomeRepositoryInterface) {
        self.repository = repository
    }
}
