//
//  SearchIngredients.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import Foundation
import SwiftUI

@MainActor
struct IngredientList<Content: View>: View {
    @Bindable var vm: IngredientViewModel
    var sortBy: ((Ingredient, Ingredient) -> Bool)?
    @ViewBuilder var content: (_ ingredient: Ingredient) -> Content
    
    var body: some View {
        List(filteredSortedIngredients) { ingredient in
            content(ingredient)
                .contextMenu {
                    Button("Edit") { vm.selectIngredient(ingredient) }
                    Button("Delete", role: .destructive) { vm.deleteIngredient(ingredient) }
                }
        }
        .navigationTitle("Ingredients")
        .searchable(text: $vm.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Ingredient name")
        .overlay { contentUnavailable }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { vm.selectIngredient() }) {
                    Image(systemName: .plus)
                }
            }
        }
        .ingredientEditor(ingredient: $vm.ingredientEditor)
    }
}

extension IngredientList {
    @ViewBuilder var contentUnavailable: some View {
        if vm.ingredients.isEmpty {
            ContentUnavailableView {
                Label("No ingredients", systemImage: .carrotFilled)
            } description: {
                Text("Add an ingredient to view it here")
            }
        } else if vm.filteredIngredients.isEmpty {
            ContentUnavailableView {
                Label("No Results", systemImage: .magnifyingGlass)
            } description: {
                Text("Check the spelling or try a new search.")
                Button("Add new ingredient \"\(vm.searchText)\"") {
                    hideKeyboard()
                    vm.quickAddIngredient(name: vm.searchText)
                }
            }
        }
    }
    
    var filteredSortedIngredients: [Ingredient] {
        if let sortBy {
            return vm.filteredIngredients.sorted(by: sortBy)
        }
        
        return vm.filteredIngredients
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        IngredientList(vm: IngredientViewModel()) { _ in }
    }
    .modelContainer(container)
}
