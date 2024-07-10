//
//  RecipeViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/24/24.
//

import Foundation

@Observable
final class RecipeViewModel: ViewModel, RecipeService {
    var recipeEditor: RecipeEditorViewModel?
    var searchText = ""
    
    var recipes: [Recipe] {
        service.recipes
    }
    
    var filteredRecipes: [Recipe] {
        searchText.isEmpty ? recipes : recipes.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    func selectRecipe(_ recipe: Recipe? = nil) {
        recipeEditor = RecipeEditorViewModel(recipe: recipe)
    }
    
    func deleteRecipe(_ recipe: Recipe) {
        service.delete(recipe)
    }
    
    func quickAddRecipe(name: String) {
        selectRecipe(Recipe(name: name))
    }
    
    func favoriteRecipe(_ recipe: Recipe) {
        recipe.isFavorite.toggle()
    }
}
