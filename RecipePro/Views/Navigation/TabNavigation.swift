//
//  TabNavigation.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/1/24.
//

import Foundation
import SwiftUI

struct TabNavigation: View {
    @State private var navigationManager = NavigationManager.shared
    
    var body: some View {
        TabView(selection: $navigationManager.selection) {
            CommonNavigation(path: $navigationManager[.recipeList]) {
                RecipeList()
            }
            .tag(NavigationManager.Routes.recipeList)
            .tabItem {
                Label("Recipes", systemImage: Constants.Icons.Recipes)
            }
            
            CommonNavigation(path: $navigationManager[.mealPlan]) {
                MealPlan()
            }
            .tag(NavigationManager.Routes.mealPlan)
            .tabItem {
                Label("Meal Plan", systemImage: Constants.Icons.Calendar)
            }
            
            CommonNavigation(path: $navigationManager[.shoppingList]) {
                ShoppingList()
            }
            .tag(NavigationManager.Routes.shoppingList)
            .tabItem {
                Label("Shopping List", systemImage: Constants.Icons.ShoppingList)
            }
            
            CommonNavigation(path: $navigationManager[.findRecipes]) {
                FindRecipes()
            }
            .tag(NavigationManager.Routes.findRecipes)
            .tabItem {
                Label("Find Recipes", systemImage: Constants.Icons.FindRecipes)
            }
            
            CommonNavigation(path: $navigationManager[.appSettings]) {
                AppSettings()
            }
            .tag(NavigationManager.Routes.appSettings)
            .tabItem {
                Label("Settings", systemImage: Constants.Icons.Settings)
            }
        }
    }
}
