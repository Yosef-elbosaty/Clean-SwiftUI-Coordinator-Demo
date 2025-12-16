//
//  SignInRepositoryInterface.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation

protocol SignInRepositoryInterface {
    func signIn(email: String, password: String) async throws -> (message: String, data: AuthEntity)
}
