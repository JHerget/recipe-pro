//
//  TabNavigation.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/1/24.
//

import Foundation
import SwiftUI

struct TabNavigation: View {
    @State private var viewModel = TabNavigationViewModel()
    
    var body: some View {
        TabView(selection: $viewModel.selection) {
            CommonNavigation(path: $viewModel[.recipeList]) {
                RecipeList()
            }
            .tag(TabNavigationViewModel.Routes.recipeList)
            .tabItem {
                Label("Recipes", systemImage: Constants.Icons.Recipes)
            }
            
            CommonNavigation(path: $viewModel[.mealPlan]) {
                MealPlan()
            }
            .tag(TabNavigationViewModel.Routes.mealPlan)
            .tabItem {
                Label("Meal Plan", systemImage: Constants.Icons.Calendar)
            }
            
            CommonNavigation(path: $viewModel[.shoppingList]) {
                ShoppingList()
            }
            .tag(TabNavigationViewModel.Routes.shoppingList)
            .tabItem {
                Label("Shopping List", systemImage: Constants.Icons.ShoppingList)
            }
            
            CommonNavigation(path: $viewModel[.findRecipes]) {
                FindRecipes()
            }
            .tag(TabNavigationViewModel.Routes.findRecipes)
            .tabItem {
                Label("Find Recipes", systemImage: Constants.Icons.FindRecipes)
            }
            
            CommonNavigation(path: $viewModel[.appSettings]) {
                AppSettings()
            }
            .tag(TabNavigationViewModel.Routes.appSettings)
            .tabItem {
                Label("Settings", systemImage: Constants.Icons.Settings)
            }
        }
    }
}
