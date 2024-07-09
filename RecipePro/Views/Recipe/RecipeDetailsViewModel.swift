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
}
