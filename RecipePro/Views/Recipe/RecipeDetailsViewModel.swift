//
//  RecipeDetailsViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/13/24.
//

import Foundation

@Observable
final class RecipeDetailsViewModel: ViewModel, RecipeService {
    var recipe: Recipe
    var editor: RecipeEditorViewModel?
    
    var isDeleted: Bool {
        service.isUnique(name: recipe.name) // If the name is unique in its own detail view then it has been deleted.
    }
    
    init(recipe: Recipe) {
        self.recipe = recipe
    }
    
    func editRecipe() {
        editor = RecipeEditorViewModel(recipe: recipe)
    }
}
