//
//  TabBarCoordinator.swift
//  Clean-SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 17/12/2025.
//


import Foundation
import SwiftUI

final class TabBarCoordinator: ObservableObject {
    
    static let shared: TabBarCoordinator = TabBarCoordinator()
    
    enum Tab: CaseIterable {
        case home
        case profile
    }
    
    @Published var selectedTab: Tab = .home
    
    private init() {
        
    }
}
