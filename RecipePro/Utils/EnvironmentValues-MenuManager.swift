//
//  EnvironmentValues-MenuManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import Foundation
import SwiftUI

struct MenuManagerKey: EnvironmentKey {
    static var defaultValue: MenuManagerProtocol = MenuManager()
}

extension EnvironmentValues {
    var menuManager: MenuManagerProtocol {
        get { self[MenuManagerKey.self] }
        set { self[MenuManagerKey.self] = newValue }
    }
}
