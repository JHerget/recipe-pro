//
//  AddRecipeView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/16/24.
//

import SwiftData
import SwiftUI

@MainActor
struct RecipeEditor: View {
    @Bindable var vm: RecipeEditorViewModel
    
    var body: some View {
        ScrollView {
            RecipeImageEditor(imageData: $vm.editRecipe.imageData)
            
            TextField("Recipe Name", text: $vm.editRecipe.name)
                .validate(message: NameError.empty.description, condition: vm.isEmptyAndChanged)
                .validate(message: NameError.notUnique.description, condition: !vm.isUnique)
                .textFieldStyle(.roundedBorder)
                .font(.title)
                .bold()
                .padding()
            
            if vm.editRecipe.parts.count > 1 {
                ForEach($vm.editRecipe.parts) { $part in
                    RecipeSection(name: $part.name, delete: vm.showSectionDeleteConfirmation) {
                        RecipePartEditor(vm: vm, part: $part)
                    }
                }
            } else {
                RecipePartEditor(vm: vm, part: $vm.editRecipe.parts[0])
            }
        }
        .navigationTitle("Recipe")
        .navigationBarTitleDisplayMode(.inline)
        .editorToolbar(model: vm)
    }
}

extension View {
    @MainActor func recipeEditor(recipe: Binding<RecipeEditorViewModel?>) -> some View {
        sheet(item: recipe) { vm in
            NavigationStack {
                RecipeEditor(vm: vm)
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.container
    
    return NavigationStack {
        RecipeEditor(vm: RecipeEditorViewModel())
    }
    .modelContainer(container)
}
