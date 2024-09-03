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
            Group {
                CommonNavigation(path: $navigationActions[.recipeList]) {
                    RecipeListDetails()
                }
                .tag(NavigationActions.Routes.recipeList)
                .tabItem {
                    Label("Recipes", systemImage: .bookPages)
                }
                
                CommonNavigation(path: $navigationActions[.mealPlan]) {
                    MealPlan()
                }
                .tag(NavigationActions.Routes.mealPlan)
                .tabItem {
                    Label("Plan", systemImage: .calendar)
                }
                
                CommonNavigation(path: $navigationActions[.shoppingList]) {
                    ShoppingList()
                }
                .tag(NavigationActions.Routes.shoppingList)
                .tabItem {
                    Label("Shopping", systemImage: .list)
                }
                
                CommonNavigation(path: $navigationActions[.findRecipes]) {
                    FindRecipes()
                }
                .tag(NavigationActions.Routes.findRecipes)
                .tabItem {
                    Label("Find Recipes", systemImage: .listSearch)
                }
                
//                CommonNavigation(path: $navigationActions[.appSettings]) {
//                    AppSettings()
//                }
//                .tag(NavigationActions.Routes.appSettings)
//                .tabItem {
//                    Label("Settings", systemImage: .gear)
//                }
            }
            .toolbarBackground(.visible, for: .tabBar)
            .toolbarBackground(Color.systemBackground, for: .tabBar)
        }
    }
}
