//
//  TabNavigationViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/6/24.
//

import Foundation
import SwiftUI

@Observable
final class TabNavigationViewModel {
    enum Routes { case recipeList, mealPlan, shoppingList, findRecipes, appSettings }
    
    private var paths: [Routes: NavigationPath] = [:]
    var selection = Routes.recipeList { didSet { newSelection(oldValue) } }
    
    subscript(path: Routes) -> NavigationPath {
        get { paths[path, default: NavigationPath()] }
        set { paths[path] = newValue }
    }
    
    func newSelection(_ oldValue: Routes) {
        if selection == oldValue {
            popToRoot()
        }
    }
    
    func popToRoot() {
        self[selection] = NavigationPath()
    }
}
