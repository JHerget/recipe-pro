//
//  RecipePart.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/25/24.
//

import Foundation
import SwiftData

@Model
class RecipePart: Codable {
    enum CodingKeys: CodingKey {
        case name, ingredients, instructions
    }
    
    var name = "Unnamed"
    @Relationship(deleteRule: .cascade) var ingredients: [IngredientItem]
    var instructions: [Instruction]
    
    init(ingredients: [IngredientItem], instructions: [Instruction]) {
        self.ingredients = ingredients
        self.instructions = instructions
    }
    
    init(name: String, ingredients: [IngredientItem], instructions: [Instruction]) {
        self.name = name
        self.ingredients = ingredients
        self.instructions = instructions
    }
    
    init() {
        ingredients = []
        instructions = []
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        ingredients = try container.decode([IngredientItem].self, forKey: .ingredients)
        instructions = try container.decode([Instruction].self, forKey: .instructions)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(ingredients, forKey: .ingredients)
        try container.encode(instructions, forKey: .instructions)
    }
}

extension RecipePart: Equatable {
    static func ==(lhs: RecipePart, rhs: RecipePart) -> Bool {
        lhs.id == rhs.id
    }
}

@MainActor
struct EditableRecipePart: Identifiable {
    let original: RecipePart
    
    let id = UUID()
    var name = "Unnamed"
    var ingredients: [EditableIngredientItem]
    var instructions: [EditableInstruction]
    
    init(for part: RecipePart) {
        original = part
        name = original.name
        ingredients = original.ingredients.map { EditableIngredientItem(for: $0) }
        instructions = original.instructions.map { EditableInstruction(for: $0) }
    }
    
    init() {
        original = RecipePart()
        name = original.name
        ingredients = original.ingredients.map { EditableIngredientItem(for: $0) }
        instructions = original.instructions.map { EditableInstruction(for: $0) }
    }
}

extension EditableRecipePart: Equatable {
    nonisolated static func ==(lhs: EditableRecipePart, rhs: EditableRecipePart) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableRecipePart: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.id
        let results = fetch(predicate: #Predicate<RecipePart> { part in
            part.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        if name != "Unnamed" {
            return true
        }
        
        if ingredients.map({ $0.ingredient }) != original.ingredients.map({ $0.ingredient }) {
            return true
        }
        
        if instructions.map({ $0.text }) != original.instructions.map({ $0.text }) {
            return true
        }
        
        for ingredient in ingredients {
            if ingredient.hasUnsavedChanges {
                return true
            }
        }
        
        for instruction in instructions {
            if instruction.hasUnsavedChanges {
                return true
            }
        }
        
        return false
    }
    
    func save() {
        original.name = name.trimmingCharacters(in: .whitespaces).lowercased().capitalized(with: .current)
        original.ingredients = ingredients.map {
            $0.save()
            return $0.original
        }
        original.instructions = instructions.map {
            $0.save()
            return $0.original
        }
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
