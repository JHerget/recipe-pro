//
//  IngredientEditorViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/9/24.
//

import Foundation

@Observable
final class IngredientEditorViewModel: EditorViewModel, IngredientService {
    var editIngredient = EditableIngredient()
    
    override var canDelete: Bool {
        !editIngredient.isNew
    }
    
    override var canSave: Bool {
        isUnique && !editIngredient.name.isEmpty
    }
    
    override var hasChanges: Bool {
        editIngredient.hasUnsavedChanges
    }
    
    var isUnique: Bool {
        service.isUnique(name: editIngredient.name.trimmingCharacters(in: .whitespaces)) || !editIngredient.isNameChanged
    }
    
    var isEmptyAndChanged: Bool {
        editIngredient.name.isEmpty && editIngredient.isNameChanged
    }
    
    init(ingredient: Ingredient? = nil) {
        if let ingredient {
            editIngredient = EditableIngredient(for: ingredient)
        }
    }
    
    override func delete() {
        editIngredient.delete()
    }
    
    override func save() {
        guard canSave else { return }
        editIngredient.save()
    }
}
