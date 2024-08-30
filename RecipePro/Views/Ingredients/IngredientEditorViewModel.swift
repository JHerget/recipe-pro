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
    var editRecipe: EditableRecipe
    
    override var canDelete: Bool {
        !editIngredient.isNew
    }
    
    override var canSave: Bool {
        !editIngredient.name.isEmpty
    }
    
    override var hasChanges: Bool {
        editIngredient.hasUnsavedChanges
    }
    
    var isEmptyAndChanged: Bool {
        editIngredient.name.isEmpty && editIngredient.isNameChanged
    }
    
    init(ingredient: Ingredient? = nil, recipe: EditableRecipe) {
        if let ingredient {
            editIngredient = EditableIngredient(for: ingredient)
        }
        
        editRecipe = recipe
    }
    
    override func delete() {
        editIngredient.delete()
        editRecipe.ingredients.removeAll { $0.id == editIngredient.original.id }
    }
    
    override func save() {
        guard canSave else { return }
        
        if editIngredient.isNew {
            editRecipe.ingredients.append(editIngredient.original)
        }
        
        editIngredient.save()
    }
    
    func selectUnit(_ unit: UnitOfMeasure) {
        editIngredient.unit = editIngredient.unit == unit
        ? .none
        : unit
    }
    
    func addCharacter(_ char: String) {
        switch char {
        case ".":
            if !editIngredient.amountBuffer.contains(char) {
                editIngredient.amountBuffer.append(char)
            }
            
            return
        default:
            editIngredient.amountBuffer.append(char)
        }
    }
    
    func deleteCharacter() {
        if editIngredient.unit.isFractional && editIngredient.amountBuffer.contains(".") {
            if let index = editIngredient.amountBuffer.firstIndex(of: ".") {
                editIngredient.amountBuffer.removeSubrange(index..<editIngredient.amountBuffer.count)
            }
            
            return
        }
        
        _ = editIngredient.amountBuffer.removeLast()
    }
}
