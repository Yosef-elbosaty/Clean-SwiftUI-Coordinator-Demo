//
//  AuthMapper.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation

struct AuthMapper {
    static func map(_ dto: AuthDTO) -> AuthEntity {
        return AuthEntity(id: dto.id, name: dto.name, email: dto.email)
    }
}
