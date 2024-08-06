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
    var selectedIngredients = [Ingredient]()
    var editMode = EditMode.inactive
    var showServingsPicker = false
    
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
        if editMode == .active {
            return false
        }
        
        if let last = editRecipe.instructions.last, last.text.count > 0 {
            return true
        }
        
        return true
    }
    
    init(recipe: Recipe? = nil) {
        if let recipe {
            editRecipe = EditableRecipe(for: recipe)
            selectedIngredients = recipe.ingredients.map { $0.ingredient }
        }
    }
    
    override func delete() {
        editRecipe.delete()
    }
    
    override func save() {
        guard canSave else { return }
        editRecipe.save()
    }
    
    func setSelectedIngredients(_ ingredients: [IngredientItem]) {
        selectedIngredients = ingredients.map { $0.ingredient }
    }
    
    func syncIngredients(old: [Ingredient], new: [Ingredient]) {
        old.forEach { ingredient in
            if !new.contains(ingredient) {
                editRecipe.ingredients.removeAll { $0.ingredient == ingredient }
            }
        }
        
        new.forEach { ingredient in
            if !old.contains(ingredient) {
                let newItem = IngredientItem(ingredient: ingredient)
                
                service.insert(newItem)
                editRecipe.ingredients.append(newItem)
            }
        }
    }
    
    func deleteIngredient(_ item: IngredientItem) {
        editRecipe.ingredients.removeAll { $0.id == item.id }
        selectedIngredients.removeAll { $0 == item.ingredient }
    }
    
    func toggleEditMode() {
        switch editMode {
        case .inactive:
            editMode = .active
            return
        default:
            editMode = .inactive
            return
        }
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
    
    func deleteInstruction(_ instruction: EditableInstruction) {
        editRecipe.instructions.removeAll { $0.id == instruction.id }
        editRecipe.instructions.setOrder()
    }
    
    func reorderInstructions(_ source: IndexSet, _ destination: Int) {
        editRecipe.instructions.move(fromOffsets: source, toOffset: destination)
        editRecipe.instructions.setOrder()
    }
}
