//
//  ProfileView.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import SwiftUI

struct ProfileView: View {
    
    //MARK: Variables Declaration
    @StateObject private var profileVM: ProfileViewModel
    
    //MARK: Initialization
    init(profileVM: ProfileViewModel) {
        self._profileVM = StateObject(wrappedValue: profileVM)
    }
    
    //MARK: Body View
    var body: some View {
        Text("Profile")
            .foregroundColor(.main)
            .font(.system(size: 30))
    }
}
