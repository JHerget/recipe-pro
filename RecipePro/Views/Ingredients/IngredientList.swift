//
//  SearchIngredients.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import Foundation
import SwiftData
import SwiftUI

struct IngredientListDestination: Destination {}

struct IngredientList: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Ingredient.name) private var ingredients: [Ingredient]
    
    @State private var selectedIngredient: Ingredient?
    @State private var searchText = ""
    
    var body: some View {
        List(filteredIngredients) { ingredient in
            Button(ingredient.name) { selectIngredient(ingredient) }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: newIngredient) {
                    Image(systemName: Constants.Icons.Add)
                }
            }
        }
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Ingredient name")
        .navigationTitle("Ingredients")
        .sheet(item: $selectedIngredient) { ingredient in
            ModalCommonNavigation {
                EditIngredient(ingredient: ingredient)
            }
        }
    }
}

extension IngredientList {
    var filteredIngredients: [Ingredient] {
        searchText.isEmpty ? ingredients : ingredients.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
}

extension IngredientList {
    func newIngredient() { selectedIngredient = Ingredient() }
    func selectIngredient(_ ingredient: Ingredient) { selectedIngredient = ingredient }
}

#Preview {
    let container = SwiftDataManager.PreviewContainer
    
    return NavigationStack {
        IngredientList()
    }
    .modelContainer(container)
}
