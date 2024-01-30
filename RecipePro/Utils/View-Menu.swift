//
//  View-Menu.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import Foundation
import SwiftUI

struct MenuModifier: ViewModifier {
    var menuService = MenuService.shared
    
    func body(content: Content) -> some View {
        ZStack {
            MenuView()
            content
                .accentColor(.primaryColor)
                .offset(menuService.menuOffset)
                .transition(.move(edge: .leading))
                .gesture(menuService.hideMenuTapGesture)
                .gesture(menuService.menuSwipeGesture)
//                .colorMultiply(menuService.showMenuShading)
        }
    }
}

extension View {
    func menu() -> some View {
        modifier(MenuModifier())
    }
}
