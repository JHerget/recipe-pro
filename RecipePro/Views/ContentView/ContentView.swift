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
            RecipeList()
                .tabItem {
                    Label("Recipes", systemImage: Constants.Icons.Recipes)
                }
            
            MealPlan()
                .tabItem {
                    Label("Meal Plan", systemImage: Constants.Icons.Calendar)
                }
            
            ShoppingList()
                .tabItem {
                    Label("Shopping List", systemImage: Constants.Icons.ShoppingList)
                }
            
            FindRecipes()
                .tabItem {
                    Label("Find Recipes", systemImage: Constants.Icons.FindRecipes)
                }
            
            AppSettings()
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
