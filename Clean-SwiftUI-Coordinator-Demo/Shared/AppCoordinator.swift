//
//  AppCoordinator.swift
//  SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import SwiftUI
import Combine

final class AppCoordinator: ObservableObject {
    
    //MARK: Variables Declaration
    static let shared: AppCoordinator = AppCoordinator()
    @Published private(set) var root: AppRoot
    private var didAddPath: () -> Void = { }
    var isLoggedIn: Bool = false
    
    enum AppRoot: Hashable {
        case auth
        case main
    }
    
    //MARK: Initialization
    private init() {
        root = isLoggedIn ? .main : .auth
    }
    
    func setRoot(_ root: AppRoot) {
        withAnimation { [weak self] in
            guard let self = self else { return }
            self.root = root
        }
    }
    
    func addPath(_ completion: @escaping () -> Void) {
        didAddPath = completion
    }
    
    func clearPaths() {
        didAddPath = { }
    }
}
