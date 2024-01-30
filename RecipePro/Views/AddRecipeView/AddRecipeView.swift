//
//  AddRecipeView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/16/24.
//

import SwiftData
import SwiftUI

struct AddRecipeView: View {
    @State private var viewModel: ViewModel
    
    var body: some View {
        NavigationStack {
            Text("Add Recipe")
                .navigationTitle("Add Recipe ")
        }
    }
    
    init(recipe: Recipe) {
        let viewModel = ViewModel(ingredientService: IngredientService.shared, recipe: recipe)
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    AddRecipeView(recipe: Recipe())
}
