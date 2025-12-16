//
//  SignUpView.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import SwiftUI

struct SignUpView: View {
    
    //MARK: Variables Declaration
    @EnvironmentObject private var coordinator: AuthCoordinator
    @StateObject private var signUpVM: SignUpViewModel
    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    
    //MARK: Initialization
    init(signUpVM: SignUpViewModel) {
        self._signUpVM = StateObject(wrappedValue: signUpVM)
    }
    
    //MARK: Body View
    var body: some View {
        VStack(spacing: 40) {
            Text("Welcome to Clean-SwiftUI-Coordinator-Demo")
                .foregroundColor(.white)
                .font(.system(size: 18))
                .frame(maxWidth: .infinity, alignment: .center)
                .frame(height: 120)
                .padding()
                .background {
                    UnevenRoundedRectangle(bottomLeadingRadius: 10, bottomTrailingRadius: 10)
                        .fill(.main)
                }
            
            VStack(spacing: 16) {
                VStack(spacing: 8) {
                    Text("Username")
                        .foregroundColor(.labels)
                        .font(.system(size: 14))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    TextField("Enter your name", text: $name)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.default)
                        .submitLabel(.done)
                }
                
                VStack(spacing: 8) {
                    Text("Email")
                        .foregroundColor(.labels)
                        .font(.system(size: 14))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    TextField("Enter your email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)
                        .submitLabel(.done)
                }
                
                VStack(spacing: 8) {
                    Text("Password")
                        .foregroundColor(.labels)
                        .font(.system(size: 14))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    SecureField("Enter your password", text: $password)
                        .textFieldStyle(.roundedBorder)
                        .submitLabel(.done)
                }
                
                Button {
                    signUpVM.signUp(name: name, email: email, password: password)
                } label: {
                    Text("Sign Up")
                        .foregroundColor(.white)
                        .font(.system(size: 18))
                        .frame(maxWidth: .infinity)
                        .padding(.all, 8)
                        .background {
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundColor(.main)
                        }
                }
                .frame(height: 56)
                
                HStack(alignment: .center, spacing: 4) {
                    Text("You have an account?")
                        .foregroundColor(.secondaryLabels)
                        .font(.system(size: 14))
                    
                    Button {
                        coordinator.pop()
                    } label: {
                        Text("Sign in")
                            .foregroundColor(.main)
                            .font(.system(size: 14))
                            .underline()
                    }
                }
            }
            .padding()
            
            Spacer()
        }
    }
}
