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
    var editMode = EditMode.inactive
    var ingredientEditor: IngredientEditorViewModel? {
        didSet { editRecipe.ingredients.removeAll { $0.name.isEmpty } }
    }
    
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
    
    func addIngredient() {
        let ingredient = Ingredient()
        editRecipe.ingredients.append(ingredient)
        ingredientEditor = IngredientEditorViewModel(ingredient: ingredient)
    }
    
    func deleteIngredient(_ item: Ingredient) {
        editRecipe.ingredients.removeAll { $0.id == item.id }
    }
    
    func dismissIngredientEditor() {
        if let editor = ingredientEditor {
            if !editor.editIngredient.name.isEmpty {
                editRecipe.ingredients.append(editor.editIngredient.original)
            }
        }
        
        ingredientEditor = nil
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
