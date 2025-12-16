//
//  SignInRepository.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation

struct SignInRepository: SignInRepositoryInterface {
    func signIn(email: String, password: String) async throws -> (message: String, data: AuthEntity) {
        //Mapper should be used here
        sleep(1)
        return ("Welcome back 🖐", AuthEntity(id: 1, name: "Yosef Elbosaty", email: "https://www.linkedin.com/in/yosef-elbosaty"))
    }
}
