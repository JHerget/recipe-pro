//
//  MenuModifier.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/6/24.
//

import Foundation
import SwiftUI

struct MenuModifier: ViewModifier {
    @State private var viewModel = MenuModifierViewModel()
    
    func body(content: Content) -> some View {
        ZStack {
            content
                .gesture(viewModel.hideMenuTapGesture)
                .gesture(viewModel.menuSwipeGesture)
            
            Menu()
                .offset(viewModel.menuOffset)
                .animation(.smooth(duration: 0.5), value: viewModel.showingMenu)
        }
        .environment(\.showMenu, viewModel.showMenu)
        .environment(\.hideMenu, viewModel.hideMenu)
    }
}

extension View {
    func insertMenu() -> some View {
        modifier(MenuModifier())
    }
}

struct ShowMenuKey: EnvironmentKey {
    static var defaultValue: () -> Void = {}
}

struct HideMenuKey: EnvironmentKey {
    static var defaultValue: () -> Void = {}
}

extension EnvironmentValues {
    var showMenu: () -> Void {
        get { self[ShowMenuKey.self] }
        set { self[ShowMenuKey.self] = newValue }
    }
    
    var hideMenu: () -> Void {
        get { self[HideMenuKey.self] }
        set { self[HideMenuKey.self] = newValue }
    }
}
