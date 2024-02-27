//
//  AddIngredient.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import SwiftData
import SwiftUI

struct EditIngredient: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Ingredient.name) private var ingredients: [Ingredient]
    
    @State private var ingredientName = ""
    @State private var tags = [Tag]()
    @State private var showingDeleteConfirmation = false
    
    @Bindable var ingredient: Ingredient
    
    var body: some View {
        Form {
            Section {
                TextField("Ingredient Name", text: $ingredientName)
            } footer: {
                if !canSave && ingredientName != ingredient.name {
                    Text(nameErrorMessage.rawValue)
                        .foregroundStyle(.red)
                }
            }
            
            Section {
                WrappingHStack {
                    ForEach(tags) { tag in
                        TagItem(tag.name)
                    }
                }
            } header: {
                HStack {
                    Text("Tags")
                    
                    Spacer()
                    
                    NavigationLink(destination: TagListSelect(selected: $tags)) {
                        Image(systemName: Constants.Icons.Add)
                    }
                }
            }
            
            Section {
                HStack {
                    Spacer()
                    Button("Delete Ingredient", role: .destructive, action: showDeleteConfirmation)
                    Spacer()
                }
            }
        }
        .navigationTitle("Ingredient")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Cancel") {
                    dismiss()
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    saveIngredient(ingredient)
                    dismiss()
                }
                .disabled(!canSave)
            }
        }
        .confirmationDialog(
            "Delete Ingredient",
            isPresented: $showingDeleteConfirmation, presenting: ingredient
        ) { tag in
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                deleteIngredient(ingredient)
                dismiss()
            }
        } message: { _ in
            Text("Are you sure you want to delete this ingredient?")
        }
        .onFirstAppear {
            ingredientName = ingredient.name
            tags = ingredient.tags
        }
    }
}

extension EditIngredient {
    var isUnique: Bool {
        ingredientName == ingredient.name
            ? true
            : ingredients.filter { $0.name == ingredientName }.isEmpty
    }
    
    var tagsChanged: Bool {
        // Tags were added.
        for tag in tags {
            if !ingredient.tags.contains(tag) {
                return true
            }
        }
        
        // Tags were removed.
        for tag in ingredient.tags {
            if !tags.contains(tag) {
                return true
            }
        }
        
        return false
    }
    
    var nameErrorMessage: NameError {
        guard !ingredientName.isEmpty else { return .empty }
        guard isUnique else { return .notUnique }
        
        return .none
    }
    
    var canSave: Bool {
        guard nameErrorMessage == .none else { return false }
        
        return true
    }
}

extension EditIngredient {
    func saveIngredient(_ ingredient: Ingredient) {
        guard canSave else { return }
        
        let isNew = ingredient.name.isEmpty
        ingredient.name = ingredientName.lowercased().capitalized(with: .current)
        ingredient.tags = tags
        
        if isNew {
            modelContext.insert(ingredient)
        }
    }
    
    func deleteIngredient(_ ingredient: Ingredient) {
        let ingredientExists = !ingredients.filter { $0.id == ingredient.id }.isEmpty
        
        guard ingredientExists else { return }
        
        modelContext.delete(ingredient)
    }
    
    func showDeleteConfirmation() {
        showingDeleteConfirmation = true
    }
}


#Preview {
    let container = SwiftDataManager.PreviewContainer
    
    return ModalCommonNavigation {
        EditIngredient(ingredient: SwiftDataManager.SampleIngredients[3])
    }
    .modelContainer(container)
}
