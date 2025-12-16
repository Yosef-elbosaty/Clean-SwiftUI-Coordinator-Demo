//
//  HomeViewModel.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

final class HomeViewModel: ObservableObject {
    
    //MARK: Variables Declaration
    private let useCase: HomeUseCaseProtocol
    
    //MARK: Initialization
    init(useCase: HomeUseCaseProtocol) {
        self.useCase = useCase
    }
    
}
