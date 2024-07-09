//
//  AddIngredient.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import SwiftData
import SwiftUI

@MainActor
struct IngredientEditor: View {
    @Bindable var vm: IngredientEditorViewModel
    
    var body: some View {
        Form {
            Section("Ingredient Name") {
                TextField("Ingredient Name", text: $vm.editIngredient.name)
                    .validate(message: NameError.empty.description, condition: vm.isEmptyAndChanged)
                    .validate(message: NameError.notUnique.description, condition: !vm.isUnique)
            }
            
            Section {
                WrappingHStack {
                    ForEach(vm.editIngredient.tags) { tag in
                        TagItem(tag.name)
                    }
                }
            } header: {
                HStack {
                    Text("Tags")
                    Spacer()
                    selectTagsLink
                }
            }
        }
        .navigationTitle("Ingredient")
        .navigationBarTitleDisplayMode(.inline)
        .editorToolbar(model: vm)
    }
}

extension IngredientEditor {
    @ViewBuilder var selectTagsLink: some View {
        NavigationLink(destination: TagListSelect(vm: TagViewModel(type: .ingredient), selected: $vm.editIngredient.tags)) {
            Text("Add Tags")
                .font(.subheadline)
        }
    }
}

extension View {
    @MainActor func ingredientEditor(ingredient: Binding<IngredientEditorViewModel?>) -> some View {
        sheet(item: ingredient) { vm in
            NavigationStack {
                IngredientEditor(vm: vm)
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        IngredientEditor(vm: IngredientEditorViewModel())
    }
    .modelContainer(container)
}
