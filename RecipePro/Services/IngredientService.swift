//
//  RecipeService.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/28/24.
//

import Foundation
import SwiftData

@MainActor
final class SharedIngredientService: ModelService<Ingredient> {
    static let shared = SharedIngredientService()
    
    var ingredients: [Ingredient] {
        models.sorted { $0.name < $1.name }
    }

    func isUnique(name: String) -> Bool {
        return ingredients.filter { $0.name.localizedCaseInsensitiveCompare(name) == .orderedSame }.isEmpty
    }
}

protocol IngredientService {
    var service: SharedIngredientService { get }
}

@MainActor
extension IngredientService {
    var service: SharedIngredientService {
        SharedIngredientService.shared
    }
}
