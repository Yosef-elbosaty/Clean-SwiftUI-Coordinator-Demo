//
//  SignUpRepository.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import Foundation

struct SignUpRepository: SignUpRepositoryInterface {
    func signUp(name: String, email: String, password: String) async throws -> (message: String, data: AuthEntity) {
        //Mapper should be used here
        sleep(1)
        return ("Welcome 🖐", AuthEntity(id: 1, name: "Yosef Elbosaty", email: "https://www.linkedin.com/in/yosef-elbosaty"))
    }
}
