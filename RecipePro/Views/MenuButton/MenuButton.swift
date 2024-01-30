//
//  MenuButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import SwiftUI

struct MenuButton: View {
    let menuService = MenuService.shared
    
    var body: some View {
        Image(systemName: Constants.Icons.Hamburger)
            .padding()
            .onTapGesture {
                menuService.showMenu()
            }
    }
}

struct MenuItemButton: View {
    let label: String
    let systemName: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: systemName)
                Text(label)
            }
            .fontWeight(.bold)
        }
    }
    
    init(_ label: String, systemName: String, action: @escaping () -> Void) {
        self.label = label
        self.systemName = systemName
        self.action = action
    }
}
