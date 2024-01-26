//
//  SearchIngredientViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/18/24.
//

import Foundation
import Observation
import SwiftUI

extension SearchIngredient {
    @Observable
    class ViewModel {
        private let ingredientService: IngredientServiceProtocol
        let onSelect: (Ingredient) -> Void
        
        var ingredientSearch = ""
        var showAddIngredient = false
        
        var filteredIngredients: [Ingredient] {
            ingredientService.filterIngredients(by: ingredientSearch)
        }
        
        init(ingredientService: IngredientServiceProtocol, onSelect: @escaping (Ingredient) -> Void) {
            self.ingredientService = ingredientService
            self.onSelect = onSelect
        }
        
        func ingredientTapped(_ ingredient: Ingredient) {
            onSelect(ingredient)
        }
        
        func showAddIngredientView() {
            showAddIngredient = true
        }
        
        func clearSearchInput() {
            ingredientSearch = ""
        }
    }
}
