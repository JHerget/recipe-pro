//
//  RecipeDetailsViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/13/24.
//

import Foundation

@Observable
final class RecipeDetailsViewModel: ViewModel {
    let recipe: Recipe
    
    init(recipe: Recipe) {
        self.recipe = recipe
    }
}
