//
//  IngredientListEdit.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/18/24.
//

import SwiftUI

struct IngredientListEditDestination: Destination {}

struct IngredientListEdit: View {
    @Bindable var vm: IngredientViewModel
    
    var body: some View {
        IngredientList(vm: vm) { ingredient in
            Button(ingredient.name) { vm.selectIngredient(ingredient) }
        }
        .ingredientEditor(ingredient: $vm.ingredientEditor)
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        IngredientListEdit(vm: IngredientViewModel())
    }
    .modelContainer(container)
}
