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
        
        init(ingredientService: IngredientServiceProtocol) {
            self.ingredientService = ingredientService
        }
    }
}
