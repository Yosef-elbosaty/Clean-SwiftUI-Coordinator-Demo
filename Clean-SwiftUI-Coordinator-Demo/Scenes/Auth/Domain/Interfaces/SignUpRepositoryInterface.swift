//
//  SignUpRepositoryInterface.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

protocol SignUpRepositoryInterface {
    func signUp(name: String, email: String, password: String) async throws -> (message: String, data: AuthEntity)
}
