//
//  MenuView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/25/24.
//

import SwiftUI

struct Menu: View {
    @Environment(\.menuManager) private var menuManager
    
    var body: some View {
        MenuWrapper {
            Text("RecipePro")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom)
            
            Group {
                MenuItemButton("Add Recipe", systemName: Constants.Icons.Recipes) {
                    NavigationManager.shared.append(Recipe())
                    menuManager.hideMenu()
                }
                
                MenuItemButton("Add Calendar Event", systemName: Constants.Icons.Calendar) {
                    menuManager.hideMenu()
                }
                
                MenuItemButton("Create Shopping List", systemName: Constants.Icons.ShoppingList) {
                    menuManager.hideMenu()
                }
            }
            .padding(.bottom, 8)
        }
    }
}

struct MenuWrapper<Content: View>: View {
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.primaryColor
                    .ignoresSafeArea()
                
                HStack {
                    VStack(alignment: .leading) {
                        content()
                        
                        Spacer()
                    }
                    .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding()
            }
            .frame(width: Constants.Layout.MenuWidth)
            .background(
                Rectangle()
                    .ignoresSafeArea()
                    .shadow(color: .black, radius: 8)
            )
            .position(
                x: Constants.Layout.MenuWidth / 2,
                y: geo.frame(in: .global).height / 2
            )
        }
    }
}

#Preview {
    return Menu()
}
