//
//  RecipeEditorViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/9/24.
//

import Foundation
import SwiftUI

@Observable
final class RecipeEditorViewModel: EditorViewModel, RecipeService {
    var editRecipe = EditableRecipe()
    var isEditingOrder = false
    var ingredientEditor: IngredientEditorViewModel?
    
    override var canDelete: Bool {
        !editRecipe.isNew
    }
    
    override var canSave: Bool {
        isUnique && !editRecipe.name.isEmpty
    }
    
    override var hasChanges: Bool {
        editRecipe.hasUnsavedChanges
    }
    
    var isUnique: Bool {
        service.isUnique(name: editRecipe.name.trimmingCharacters(in: .whitespaces)) || !editRecipe.isNameChanged
    }
    
    var isEmptyAndChanged: Bool {
        editRecipe.name.isEmpty && editRecipe.isNameChanged
    }
    
    var canAddInstruction: Bool {
        if isEditingOrder {
            return false
        }
        
        if let last = editRecipe.instructions.last, last.text.count > 0 {
            return true
        }
        
        return false
    }
    
    init(recipe: Recipe? = nil) {
        if let recipe {
            editRecipe = EditableRecipe(for: recipe)
        }
    }
    
    override func delete() {
        editRecipe.delete()
    }
    
    override func save() {
        guard canSave else { return }
        editRecipe.save()
    }
    
    func editIngredient(_ ingredient: Ingredient? = nil) {
        ingredientEditor = IngredientEditorViewModel(ingredient: ingredient, recipe: editRecipe)
    }
    
//    func deleteIngredient(_ ingredient: Ingredient) {
//        editRecipe.ingredients.removeAll { $0.id == ingredient.id }
//        service.delete(ingredient)
//    }
    
    func deleteIngredient(_ indices: IndexSet) {
        for index in indices {
            let ingredient = editRecipe.ingredients[index]
            service.delete(ingredient)
        }
        
        editRecipe.ingredients.remove(atOffsets: indices)
    }
    
    func toggleEditMode() {
        isEditingOrder.toggle()
    }
    
    func addInstruction() {
        if editRecipe.instructions.isEmpty {
            editRecipe.instructions.append(EditableInstruction(for: Instruction(text: "", order: 1)))
            return
        }
        
        if canAddInstruction {
            editRecipe.instructions.append(EditableInstruction(for: Instruction(text: "", order: editRecipe.instructions.count + 1)))
            return
        }
    }
    
    func deleteInstruction(_ indices: IndexSet) {
        editRecipe.instructions.remove(atOffsets: indices)
        editRecipe.instructions.setOrder()
    }
}
