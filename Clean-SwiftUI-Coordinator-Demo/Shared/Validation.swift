//
//  Validation.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import Foundation

struct Validation {
    static func validate(name: String) throws -> String {
        guard !name.isEmpty else { throw ValidationErrors.emptyName }
        guard name.count > 1 else { throw ValidationErrors.shortName }
        return name
    }
    
    static func validate(password: String) throws -> String {
        guard !password.isEmpty else { throw ValidationErrors.emptyPassword }
        guard password.count > 5 else { throw ValidationErrors.shortPassword }
        return password
    }
    
    static func validate(email: String?) throws -> String{
        guard let email = email, !email.isEmpty else{
            throw ValidationErrors.emptyEmail
        }
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let result = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        
        guard result.evaluate(with: email) else{
            throw ValidationErrors.invalidEmail
        }
        return email
    }
}

enum ValidationErrors: Error {
    case emptyName
    case shortName
    case emptyPassword
    case shortPassword
    case emptyEmail
    case invalidEmail
}

extension ValidationErrors: LocalizedError{
    var errorDescription: String?{
        switch self{
        case .emptyName: "Please make sure you entered the name field"
        case .shortName: "Name is too short, it should be 2 characters at least"
        case .emptyPassword: "Please make sure you entered the password field"
        case .shortPassword: "Password is too short, it should be 6 characters / numbers at least"
        case .emptyEmail: "Please make sure you entered the email field"
        case .invalidEmail: "Email is invalid, make sure you entered it in a correct format"
        }
    }
}
