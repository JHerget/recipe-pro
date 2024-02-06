//
//  MenuButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import SwiftUI

struct MenuButton: View {
    let action: () -> Void
    
    var body: some View {
        Image(systemName: Constants.Icons.Hamburger)
            .padding()
            .onTapGesture {
                action()
            }
    }
}

struct MenuItemButton: View {
    @Environment(\.hideMenu) private var hideMenu
    
    let label: String
    let systemName: String
    let item: any Hashable
    
    var body: some View {
        Button {
            NavigationManager.shared.append(item)
            hideMenu()
        } label: {
            Label(label, systemImage: systemName)
                .fontWeight(.bold)
        }
    }
    
    init(_ label: String, systemName: String, item: any Hashable) {
        self.label = label
        self.systemName = systemName
        self.item = item
    }
}
