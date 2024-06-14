//
//  IngredientViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/23/24.
//

import Foundation

@Observable
final class IngredientViewModel: ViewModel, IngredientService {
    var ingredientEditor: IngredientEditorViewModel?
    var searchText = ""
    
    var ingredients: [Ingredient] {
        service.ingredients
    }
    
    var filteredIngredients: [Ingredient] {
        searchText.isEmpty ? ingredients : ingredients.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    func quickAddIngredient(name: String) {
        selectIngredient(Ingredient(name: name, tags: []))
    }
    
    func selectIngredient(_ ingredient: Ingredient? = nil) {
        ingredientEditor = IngredientEditorViewModel(ingredient: ingredient)
    }
    
    func deleteIngredient(_ ingredient: Ingredient) {
        service.delete(ingredient)
    }
}
