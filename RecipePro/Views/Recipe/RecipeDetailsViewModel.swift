//
//  RecipeDetailsViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/13/24.
//

import Foundation

@Observable
final class RecipeDetailsViewModel: ViewModel {
    var recipe: Recipe
    var editor: RecipeEditorViewModel?
    
    init(recipe: Recipe) {
        self.recipe = recipe
    }
    
    func editRecipe() {
        editor = RecipeEditorViewModel(recipe: recipe)
    }
    
    func sortedIngredients(_ items: [IngredientItem]) -> [IngredientItem] {
        items.sorted { $0.name < $1.name }
    }
    
    func sortedInstructions(_ instructions: [Instruction]) -> [Instruction] {
        instructions.sorted { $0.orderNumber < $1.orderNumber }
    }
}
