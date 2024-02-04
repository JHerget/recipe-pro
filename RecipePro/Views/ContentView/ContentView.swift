//
//  ContentView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/14/24.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.menuManager) private var menuManager
    
    var body: some View {
        ZStack {
            TabNavigation()
                .accentColor(.primaryColor)
                .gesture(menuManager.hideMenuTapGesture)
                .gesture(menuManager.menuSwipeGesture)
            
            Menu()
                .offset(menuManager.menuOffset)
                .transition(.move(edge: .leading))
        }
    }
}

#Preview {
    ContentView()
}
