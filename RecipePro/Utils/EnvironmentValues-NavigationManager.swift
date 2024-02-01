//
//  EnvironmentValues-NavigationManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/1/24.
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
    
    func removeAll() {
        path.wrappedValue = NavigationPath()
    }
}

struct NavigationActionsKey: EnvironmentKey {
    static var defaultValue = NavigationPathActions(path: .constant(NavigationPath()))
}

extension EnvironmentValues {
    var navigationPath: NavigationPathActions {
        get { self[NavigationActionsKey.self] }
        set { self[NavigationActionsKey.self] = newValue }
    }
}
