//
//  RecipeListSelect.swift
//  RecipePro
//
//  Created by Jordan Herget on 7/11/24.
//

import Foundation
import SwiftUI

@MainActor
struct RecipeListSelect: View {
    @Bindable var vm = RecipeViewModel()
    @Binding var selected: [Recipe]
    
    var body: some View {
        RecipeList(vm: vm, sortBy: sortBySelectedFirst) { recipe in
            HStack {
                Button(action: { selectRecipe(recipe) }) {
                    RecipeListItem(recipe: recipe)
                }
                
                if selected.contains(recipe) {
                    Spacer()
                    Image(systemName: .checkmark)
                }
            }
        }
        .onChange(of: vm.recipes, checkSelectedExist)
    }
}

extension RecipeListSelect {
    func selectRecipe(_ recipe: Recipe) {
        withAnimation {
            if selected.contains(recipe) {
                selected.removeAll { $0.id == recipe.id }
                return
            }
            
            selected.append(recipe)
        }
    }
    
    func checkSelectedExist() {
        for recipe in selected {
            if !vm.recipes.contains(recipe) {
                selected.removeAll { $0.id == recipe.id }
            }
        }
    }
    
    func sortBySelectedFirst(_ lhs: Recipe, _ rhs: Recipe) -> Bool {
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
    NavigationStack {
        RecipeListSelect(selected: .constant([]))
    }
}
