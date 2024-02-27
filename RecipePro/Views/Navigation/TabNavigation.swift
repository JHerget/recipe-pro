//
//  TabNavigation.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/1/24.
//

import Foundation
import SwiftUI

struct TabNavigation: View {
    @State private var navigationActions = NavigationActions()
    
    var body: some View {
        TabView(selection: $navigationActions.selection) {
            CommonNavigation(path: $navigationActions[.recipeList]) {
                RecipeList()
            }
            .tag(NavigationActions.Routes.recipeList)
            .tabItem {
                Label("Recipes", systemImage: Constants.Icons.Recipes)
            }
            
            CommonNavigation(path: $navigationActions[.mealPlan]) {
                MealPlan()
            }
            .tag(NavigationActions.Routes.mealPlan)
            .tabItem {
                Label("Meal Plan", systemImage: Constants.Icons.Calendar)
            }
            
            CommonNavigation(path: $navigationActions[.shoppingList]) {
                ShoppingList()
            }
            .tag(NavigationActions.Routes.shoppingList)
            .tabItem {
                Label("Shopping List", systemImage: Constants.Icons.ShoppingList)
            }
            
            CommonNavigation(path: $navigationActions[.findRecipes]) {
                FindRecipes()
            }
            .tag(NavigationActions.Routes.findRecipes)
            .tabItem {
                Label("Find Recipes", systemImage: Constants.Icons.FindRecipes)
            }
            
            CommonNavigation(path: $navigationActions[.appSettings]) {
                AppSettings()
            }
            .tag(NavigationActions.Routes.appSettings)
            .tabItem {
                Label("Settings", systemImage: Constants.Icons.Settings)
            }
        }
    }
}
