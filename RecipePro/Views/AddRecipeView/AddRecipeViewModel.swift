//
//  AddRecipeViewController.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/16/24.
//

import Foundation
import Observation

extension AddRecipeView {
    @Observable
    class ViewModel {
        private var ingredientService: IngredientServiceProtocol
        var recipe: Recipe
        
        init(ingredientService: IngredientServiceProtocol, recipe: Recipe) {
            self.ingredientService = ingredientService
            self.recipe = recipe
        }
    }
}
