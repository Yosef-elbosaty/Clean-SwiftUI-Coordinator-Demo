//
//  SignInView.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import SwiftUI

struct SignInView: View {
    
    //MARK: Variables Declaration
    @EnvironmentObject private var coordinator: AuthCoordinator
    @StateObject private var signInVM: SignInViewModel
    @State private var email: String = ""
    @State private var password: String = ""
    
    //MARK: Initialization
    init(signInVM: SignInViewModel) {
        self._signInVM = StateObject(wrappedValue: signInVM)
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
                    signInVM.signIn(email: email, password: password)
                } label: {
                    Text("Sign in")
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
                    Text("You don't have an account?")
                        .foregroundColor(.secondaryLabels)
                        .font(.system(size: 14))
                    
                    Button {
                        coordinator.push(.signUp)
                    } label: {
                        Text("Join us")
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
