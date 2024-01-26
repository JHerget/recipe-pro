//
//  AddIngredientView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/17/24.
//

import SwiftUI

struct AddIngredientView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: ViewModel
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Ingredient name", text: $viewModel.ingredientName)
            }
            .navigationTitle("Add Ingredient")
            .toolbar {
                Button("Done") {
                    viewModel.addIngredient()
                    dismiss()
                }
            }
        }
    }
    
    init() {
        let viewModel = ViewModel(ingredientService: IngredientService.shared)
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    return AddIngredientView()
}
