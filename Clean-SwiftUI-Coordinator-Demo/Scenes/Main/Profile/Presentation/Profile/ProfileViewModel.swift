//
//  ProfileViewModel.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

final class ProfileViewModel: ObservableObject {
    
    //MARK: Variables Declaration
    private let useCase: ProfileUseCaseProtocol
    
    //MARK: Initialization
    init(useCase: ProfileUseCaseProtocol) {
        self.useCase = useCase
    }
    
}
