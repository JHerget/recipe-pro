//
//  MenuView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/25/24.
//

import SwiftUI

struct Menu: View {
    @State private var viewModel: MenuViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.primaryColor
                    .ignoresSafeArea()
                
                HStack {
                    VStack(alignment: .leading) {
                        Group {
                            addRecipe
                            addCalendarItem
                            createShoppingList
                        }
                        .padding(.bottom, 8)
                        
                        Spacer()
                    }
                    .foregroundColor(.white)
                    .navigationTitle("RecipePro")
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
    
    var addRecipe: some View {
        MenuItemButton("Add Recipe", systemName: Constants.Icons.Recipes) {
            
        }
    }
    
    var addCalendarItem: some View {
        MenuItemButton("Add Calendar Event", systemName: Constants.Icons.Calendar) {
            
        }
    }
    
    var createShoppingList: some View {
        MenuItemButton("Create Shopping List", systemName: Constants.Icons.ShoppingList) {
            
        }
    }
    
    init() {
        let viewModel = MenuViewModel()
        _viewModel = State(initialValue: viewModel)
        
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor.white]
    }
}

#Preview {
    return Menu()
}
