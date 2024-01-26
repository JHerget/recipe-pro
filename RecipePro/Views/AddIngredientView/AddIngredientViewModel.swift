//
//  AddIngredientViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/20/24.
//

import Foundation
import Observation

extension AddIngredientView {
    @Observable
    class ViewModel {
        var ingredientService: IngredientServiceProtocol
        
        var ingredientName = ""
        
        init(ingredientService: IngredientServiceProtocol) {
            self.ingredientService = ingredientService
        }
        
        func addIngredient() {
            if ingredientName.count > 0 {
                ingredientService.addIngredient(
                    Ingredient(name: ingredientName, tags: [])
                )
            }
        }
    }
}
