//
//  View-Menu.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import Foundation
import SwiftUI

struct MenuModifier: ViewModifier {
    @Environment(\.menuManager) private var menuManager
    
    func body(content: Content) -> some View {
        ZStack {
            Menu()
            content
                .accentColor(.primaryColor)
                .offset(menuManager.menuOffset)
                .transition(.move(edge: .leading))
                .gesture(menuManager.hideMenuTapGesture)
                .gesture(menuManager.menuSwipeGesture)
//                .colorMultiply(menuManager.showMenuShading)
        }
    }
}

extension View {
    func menu() -> some View {
        modifier(MenuModifier())
    }
}
