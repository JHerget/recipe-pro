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
            Text("Placeholder")
                .navigationTitle("Add Recipe")
        }
    }
    
    init() {
        let viewModel = ViewModel(ingredientService: IngredientService.shared)
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    AddRecipeView()
}
