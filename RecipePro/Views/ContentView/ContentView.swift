//
//  ContentView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/14/24.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    var body: some View {
        TabView {
            RecipeListView()
                .tabItem {
                    Label("Recipes", systemImage: Constants.Icons.Recipes)
                }
            
            CalendarView()
                .tabItem {
                    Label("Calendar", systemImage: Constants.Icons.Calendar)
                }
            
            ShoppingListView()
                .tabItem {
                    Label("Shopping List", systemImage: Constants.Icons.ShoppingList)
                }
            
            FindRecipesView()
                .tabItem {
                    Label("Find Recipes", systemImage: Constants.Icons.FindRecipes)
                }
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: Constants.Icons.Settings)
                }
        }
        .menu()
    }
}

#Preview {
    ContentView()
}
