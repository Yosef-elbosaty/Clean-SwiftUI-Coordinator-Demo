//
//  HomeView.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//

import SwiftUI

struct HomeView: View {
    
    //MARK: Variables Declaration
    @StateObject private var homeVM: HomeViewModel
    
    //MARK: Initialization
    init(homeVM: HomeViewModel) {
        self._homeVM = StateObject(wrappedValue: homeVM)
    }
    
    //MARK: Body View
    var body: some View {
        Text("Home")
            .foregroundColor(.main)
            .font(.system(size: 30))
    }
}
