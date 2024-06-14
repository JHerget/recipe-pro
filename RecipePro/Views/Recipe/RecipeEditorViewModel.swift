//
//  RecipeEditorViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/9/24.
//

import Foundation

@Observable
final class RecipeEditorViewModel: EditorViewModel, RecipeService {
    var editRecipe = EditableRecipe()
    var showingSectionDeleteConfirmation = false
    var selectedIngredients = [Ingredient]()
    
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
    
    func addSection() {
        editRecipe.parts.append(EditableRecipePart())
    }
    
    func removeSection(_ section: EditableRecipePart) {
        editRecipe.parts.removeAll { $0.id == section.id }
    }
    
    func showSectionDeleteConfirmation() {
        showingSectionDeleteConfirmation = true
    }
    
    func setSelectedIngredients(_ ingredients: [EditableIngredientItem]) {
        selectedIngredients = ingredients.map { $0.ingredient }
    }
    
    func syncIngredients(_ items: [EditableIngredientItem]) -> [EditableIngredientItem] {
        var newItemsList = items
        let currentIngredients = items.map { $0.ingredient }
        
        for ingredient in selectedIngredients {
            if !currentIngredients.contains(ingredient) {
                newItemsList.append(EditableIngredientItem(ingredient: ingredient))
            }
        }
        
        for ingredient in currentIngredients {
            if !selectedIngredients.contains(ingredient) {
                newItemsList.removeAll { $0.ingredient.id == ingredient.id }
            }
        }
        
        return newItemsList
    }
}
