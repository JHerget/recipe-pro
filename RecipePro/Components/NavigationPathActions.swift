//
//  NavigationPathActions.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/6/24.
//

import Foundation
import SwiftUI

struct NavigationPathActions {
    var path: Binding<NavigationPath>
    
    func append(_ value: any Hashable) {
        path.wrappedValue.append(value)
    }
    
    func replace(_ value: any Hashable) {
        path.wrappedValue.removeLast()
        path.wrappedValue.append(value)
    }
    
    func removeLast(_ k: Int = 1) {
        path.wrappedValue.removeLast(k)
    }
    
    func popToRoot() {
        path.wrappedValue = NavigationPath()
    }
}

struct NavigationPathActionsKey: EnvironmentKey {
    nonisolated(unsafe) static var defaultValue = NavigationPathActions(path: .constant(NavigationPath()))
}

extension EnvironmentValues {
    var navigationPath: NavigationPathActions {
        get { self[NavigationPathActionsKey.self] }
        set { self[NavigationPathActionsKey.self] = newValue }
    }
}
