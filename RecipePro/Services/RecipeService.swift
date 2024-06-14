//
//  RecipeService.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/28/24.
//

import Foundation
import SwiftData

@MainActor
final class SharedRecipeService: ModelService<Recipe> {
    static let shared = SharedRecipeService()
    
    var recipes: [Recipe] {
        models.sorted { $0.name < $1.name }
    }

    func isUnique(name: String) -> Bool {
        return recipes.filter { $0.name.localizedCaseInsensitiveCompare(name) == .orderedSame }.isEmpty
    }
}

protocol RecipeService {
    var service: SharedRecipeService { get }
}

@MainActor
extension RecipeService {
    var service: SharedRecipeService {
        SharedRecipeService.shared
    }
}
