//
//  Coordinator.swift
//  SwiftUI-Coordinator-Demo
//
//  Created by Yosef Elbosaty on 15/12/2025.
//

import SwiftUI
import Combine

protocol Coordinator: ObservableObject {
    associatedtype Route: Hashable
    var path: NavigationPath { get set }
    var presentedSheet: Route? { get set }
    var presentedFullScreen: Route? { get set }
    var rootView: AnyView { get }
    func build(_ route: Route) -> AnyView
    func push(_ route: Route)
    func pop(to index: Int)
    func popToRoute(range: Range<Int>)
    func popToRoot()
    func presentSheet(_ sheet: Route)
    func dismissSheet()
    func presentFullScreen(_ cover: Route)
    func dismissFullScreen()
}
