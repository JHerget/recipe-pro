//
//  Ingredient.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData

@Model
class Ingredient: Codable {
    enum CodingKeys: CodingKey {
        case name, tags
    }
    
    var name: String
    var tags: [Tag]
    
    init(name: String, tags: [Tag]) {
        self.name = name
        self.tags = tags
    }
    
    init() {
        name = ""
        tags = []
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        tags = try container.decode([Tag].self, forKey: .tags)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(tags, forKey: .tags)
    }
}

extension Ingredient: Equatable, Comparable {
    static func ==(lhs: Ingredient, rhs: Ingredient) -> Bool {
        lhs.id == rhs.id
    }
    
    static func <(lhs: Ingredient, rhs: Ingredient) -> Bool {
        lhs.name < rhs.name
    }
}

@MainActor
struct EditableIngredient: Identifiable {
    let original: Ingredient
    
    let id = UUID()
    var name: String
    var tags: [Tag]
    
    var isNameChanged: Bool {
        name != original.name
    }
    
    init(for ingredient: Ingredient) {
        original = ingredient
        name = original.name
        tags = original.tags
    }
    
    init() {
        original = Ingredient()
        name = original.name
        tags = original.tags
    }
}

extension EditableIngredient: Equatable {
    nonisolated static func ==(lhs: EditableIngredient, rhs: EditableIngredient) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableIngredient: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.persistentModelID
        let results = fetch(predicate: #Predicate<Ingredient> { ingredient in
            ingredient.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        isNameChanged || tags != original.tags
    }
    
    func save() {
        original.name = name.trimmingCharacters(in: .whitespaces).lowercased().capitalized(with: .current)
        original.tags = tags
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
