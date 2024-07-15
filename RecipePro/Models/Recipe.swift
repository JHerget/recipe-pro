//
//  Recipe.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import SwiftData
import SwiftUI

@Model
class Recipe: Codable {
    enum CodingKeys: CodingKey {
        case name, servings, prepTime, calories, ingredients, instructions, related, tags, imageData
    }
    
    var name: String
    var servings: Int?
    var prepTime: Int?
    var calories: Int?
    var ingredients: [IngredientItem]
    var instructions: [Instruction]
    @Relationship(deleteRule: .noAction) var related: [Recipe]
    @Relationship(deleteRule: .noAction) var tags: [Tag]
    @Attribute(.externalStorage) var imageData: Data?
    var isFavorite: Bool = false
    
    var image: UIImage? {
        if let data = imageData {
            return UIImage(data: data)!
        }
        
        return nil
    }
    
    init(
        name: String,
        servings: Int? = nil,
        prepTime: Int? = nil,
        calories: Int? = nil,
        ingredients: [IngredientItem] = [],
        instructions: [Instruction] = [],
        related: [Recipe] = [],
        tags: [Tag] = [],
        imageData: Data? = nil
    ) {
        self.name = name
        self.servings = servings
        self.prepTime = prepTime
        self.calories = calories
        self.ingredients = ingredients
        self.instructions = instructions
        self.related = related
        self.tags = tags
        self.imageData = imageData
    }
    
    init() {
        name = ""
        servings = nil
        prepTime = nil
        calories = nil
        ingredients = []
        instructions = []
        related = []
        tags = []
        imageData = nil
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        servings = try container.decode(Int?.self, forKey: .servings)
        prepTime = try container.decode(Int?.self, forKey: .prepTime)
        calories = try container.decode(Int?.self, forKey: .calories)
        ingredients = try container.decode([IngredientItem].self, forKey: .tags)
        instructions = try container.decode([Instruction].self, forKey: .tags)
        related = try container.decode([Recipe].self, forKey: .tags)
        tags = try container.decode([Tag].self, forKey: .tags)
        imageData = try container.decode(Data?.self, forKey: .imageData)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(servings, forKey: .servings)
        try container.encode(prepTime, forKey: .prepTime)
        try container.encode(calories, forKey: .calories)
        try container.encode(ingredients, forKey: .ingredients)
        try container.encode(instructions, forKey: .instructions)
        try container.encode(related, forKey: .related)
        try container.encode(tags, forKey: .tags)
        try container.encode(imageData, forKey: .imageData)
    }
}

extension Recipe: Equatable, Comparable {
    static func ==(lhs: Recipe, rhs: Recipe) -> Bool {
        lhs.id == rhs.id
    }
    
    static func <(lhs: Recipe, rhs: Recipe) -> Bool {
        lhs.name < rhs.name
    }
}

extension Recipe {
    @MainActor static var sampleRecipe = Recipe()
}

@MainActor
struct EditableRecipe: Identifiable {
    let original: Recipe
    
    let id = UUID()
    var name: String
    var servings: Int?
    var prepTime: Int?
    var calories: Int?
    var ingredients: [IngredientItem]
    var instructions: [EditableInstruction]
    var related: [Recipe]
    var tags: [Tag]
    var imageData: Data?
    
    var isNameChanged: Bool {
        name != original.name
    }
    
    init(for recipe: Recipe) {
        original = recipe
        name = original.name
        servings = original.servings
        prepTime = original.prepTime
        calories = original.calories
        ingredients = original.ingredients
        instructions = original.instructions.map { EditableInstruction(for: $0) }
        related = original.related
        tags = original.tags
        imageData = original.imageData
        
        instructions.sort()
    }
    
    init() {
        original = Recipe()
        name = original.name
        servings = original.servings
        prepTime = original.prepTime
        calories = original.calories
        ingredients = original.ingredients
        instructions = original.instructions.map { EditableInstruction(for: $0) }
        related = original.related
        tags = original.tags
        imageData = original.imageData
    }
}

extension EditableRecipe: Equatable {
    nonisolated static func ==(lhs: EditableRecipe, rhs: EditableRecipe) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableRecipe: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.persistentModelID
        let results = fetch(predicate: #Predicate<Recipe> { recipe in
            recipe.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        isNameChanged ||
        servings != original.servings ||
        prepTime != original.prepTime ||
        calories != original.calories ||
        ingredients != original.ingredients ||
        instructions.map({ $0.hasUnsavedChanges }).contains(true) ||
        related != original.related ||
        tags != original.tags ||
        imageData != original.imageData
    }
    
    func save() {
        original.name = name.trimmingCharacters(in: .whitespaces).lowercased().capitalized(with: .current)
        original.servings = servings
        original.prepTime = prepTime
        original.calories = calories
        original.related = related
        original.tags = tags
        original.imageData = imageData
        
        original.ingredients.forEach { item in
            if !ingredients.contains(item) {
                delete(item)
            }
        }
        
        original.ingredients = ingredients
        
        let currentInstructions = instructions.map { $0.original }
        original.instructions.forEach { instruction in
            if !currentInstructions.contains(instruction) {
                delete(instruction)
            }
        }
        
        original.instructions = instructions.map {
            $0.save()
            return $0.original
        }
        original.instructions.removeAll { $0.text.isEmpty }
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
