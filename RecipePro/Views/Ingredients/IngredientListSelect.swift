//
//  IngredientListSelect.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/18/24.
//

import SwiftData
import SwiftUI

@MainActor
struct IngredientListSelect: View {
    @Bindable var vm = IngredientViewModel()
    @Binding var selected: [Ingredient]
    
    var body: some View {
        VStack {
            IngredientList(vm: vm, sortBy: sortBySelectedFirst) { ingredient in
                HStack {
                    Button(ingredient.name) { selectIngredient(ingredient) }
                    
                    if selected.contains(ingredient) {
                        Spacer()
                        Image(systemName: Constants.Icons.Checkmark)
                    }
                }
            }
        }
        .onChange(of: vm.ingredients, checkSelectedExist)
    }
}

extension IngredientListSelect {
    func selectIngredient(_ ingredient: Ingredient) {
        withAnimation {
            if selected.contains(ingredient) {
                selected.removeAll { $0.id == ingredient.id }
                return
            }
            
            selected.append(ingredient)
        }
    }
    
    func checkSelectedExist() {
        for ingredient in selected {
            if !vm.ingredients.contains(ingredient) {
                selected.removeAll { $0.id == ingredient.id }
            }
        }
    }
    
    func sortBySelectedFirst(_ lhs: Ingredient, _ rhs: Ingredient) -> Bool {
        let containsLhs = selected.contains(lhs)
        let containsRhs = selected.contains(rhs)
        
        if !containsLhs || !containsRhs {
            if containsLhs { return true }
            if containsRhs { return false }
        }
        
        return lhs < rhs
    }
}

#Preview {
    let container = SwiftDataManager.container
    
    return NavigationStack {
        IngredientListSelect(selected: .constant([Ingredient()]))
    }
    .modelContainer(container)
}
