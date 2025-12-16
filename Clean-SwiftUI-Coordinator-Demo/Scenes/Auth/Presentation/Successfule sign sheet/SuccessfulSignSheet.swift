//
//  SuccessfulSignSheet.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import SwiftUI

struct SuccessfulSignSheet: View {
    
    //MARK: Variables Declaration
    private var message: String
    
    //MARK: Initialization
    init(message: String) {
        self.message = message
    }
    
    //MARK: Body View
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.seal.fill")
                .resizable()
                .foregroundColor(.green)
                .frame(width: 240, height: 240)
            
            Text(message)
                .foregroundColor(.black)
                .font(.title)
                .frame(maxWidth: .infinity, alignment: .center)
        }
        .padding()
    }
}
