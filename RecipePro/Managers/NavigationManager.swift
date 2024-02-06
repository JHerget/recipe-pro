//
//  EnvironmentValues-NavigationManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/1/24.
//

import Foundation
import SwiftUI

@Observable
class NavigationManager {
    static var shared = NavigationManager()
    enum Routes { case recipeList, mealPlan, shoppingList, findRecipes, appSettings }
    
    private var paths: [Routes: NavigationPath] = [:]
    var selection = Routes.recipeList
    
    private init() {}
    
    subscript(path: Routes) -> NavigationPath {
        get { paths[path, default: NavigationPath()] }
        set { paths[path] = newValue }
    }
    
    func getPaths() -> [Routes: NavigationPath] {
        return paths
    }
    
    func append(_ value: any Hashable) {
        self[selection].append(value)
    }
    
    func replace(_ value: any Hashable) {
        self[selection].removeLast()
        self[selection].append(value)
    }
    
    func removeLast(_ k: Int = 1) {
        self[selection].removeLast(k)
    }
    
    func popToRoot() {
        self[selection] = NavigationPath()
    }
}
