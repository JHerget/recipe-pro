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
        case name, imageData, tags, parts
    }
    
    var name: String
    @Attribute(.externalStorage) var imageData: Data?
    var tags: [Tag]
    @Relationship(deleteRule: .cascade) var parts: [RecipePart]
    var isFavorite: Bool = false
    
    var image: UIImage? {
        if let data = imageData {
            return UIImage(data: data)!
        }
        
        return nil
    }
    
    init(name: String, tags: [Tag], parts: [RecipePart], imageData: Data? = nil) {
        self.name = name
        self.imageData = imageData
        self.tags = tags
        self.parts = parts
    }
    
    init() {
        name = ""
        imageData = nil
        tags = []
        parts = []
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        imageData = try container.decode(Data?.self, forKey: .imageData)
        tags = try container.decode([Tag].self, forKey: .tags)
        parts = try container.decode([RecipePart].self, forKey: .parts)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(imageData, forKey: .imageData)
        try container.encode(tags, forKey: .tags)
        try container.encode(parts, forKey: .parts)
    }
}

extension Recipe: Equatable {
    static func ==(lhs: Recipe, rhs: Recipe) -> Bool {
        lhs.id == rhs.id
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
    var imageData: Data?
    var tags: [Tag]
    var parts: [EditableRecipePart]
    
    var isNameChanged: Bool {
        name != original.name
    }
    
    init(for recipe: Recipe) {
        original = recipe
        name = original.name
        imageData = original.imageData
        tags = original.tags
        parts = original.parts.map { EditableRecipePart(for: $0) }
        
        if parts.isEmpty {
            parts.append(EditableRecipePart())
        }
    }
    
    init() {
        original = Recipe()
        name = original.name
        imageData = original.imageData
        tags = original.tags
        parts = original.parts.map { EditableRecipePart(for: $0) }
        
        if parts.isEmpty {
            parts.append(EditableRecipePart())
        }
    }
}

extension EditableRecipe: Equatable {
    nonisolated static func ==(lhs: EditableRecipe, rhs: EditableRecipe) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableRecipe: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.id
        let results = fetch(predicate: #Predicate<Recipe> { recipe in
            recipe.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        if isNameChanged || imageData != original.imageData || tags != original.tags {
            return true
        }
        
        for part in parts {
            if part.hasUnsavedChanges {
                return true
            }
        }
        
        return false
    }
    
    func save() {
        original.name = name.trimmingCharacters(in: .whitespaces).lowercased().capitalized(with: .current)
        original.imageData = imageData
        original.tags = tags
        original.parts = parts.map {
            $0.save()
            return $0.original
        }
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
