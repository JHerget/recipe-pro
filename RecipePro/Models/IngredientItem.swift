//
//  IngredientItem.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/8/24.
//

import Foundation
import SwiftData

@Model
class IngredientItem: Codable {
    enum CodingKeys: CodingKey {
        case ingredient, amount, unit
    }
    
    @Relationship(deleteRule: .noAction) var ingredient: Ingredient
    var amount: Float
    var unit: UnitOfMeasure
    
    var name: String {
        ingredient.name
    }
    
    init(ingredient: Ingredient, amount: Float = 0, unit: UnitOfMeasure = .none) {
        self.ingredient = ingredient
        self.amount = amount
        self.unit = unit
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        ingredient = try container.decode(Ingredient.self, forKey: .ingredient)
        amount = try container.decode(Float.self, forKey: .amount)
        unit = try container.decode(UnitOfMeasure.self, forKey: .unit)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(ingredient, forKey: .ingredient)
        try container.encode(amount, forKey: .amount)
        try container.encode(unit, forKey: .unit)
    }
}

extension IngredientItem: Equatable {
    static func ==(lhs: IngredientItem, rhs: IngredientItem) -> Bool {
        lhs.ingredient == rhs.ingredient
    }
}

@MainActor
struct EditableIngredientItem: Identifiable {
    let original: IngredientItem
    
    let id = UUID()
    var ingredient: Ingredient
    var amount: Float
    var unit: UnitOfMeasure
    
    var name: String {
        ingredient.name
    }
    
    init(for item: IngredientItem) {
        original = item
        ingredient = original.ingredient
        amount = original.amount
        unit = original.unit
    }
    
    init(ingredient: Ingredient) {
        original = IngredientItem(ingredient: ingredient, amount: 0)
        
        SwiftDataManager.context.insert(original)
        
        self.ingredient = original.ingredient
        amount = original.amount
        unit = original.unit
    }
}

extension EditableIngredientItem: Equatable {
    nonisolated static func ==(lhs: EditableIngredientItem, rhs: EditableIngredientItem) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableIngredientItem: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.persistentModelID
        let results = fetch(predicate: #Predicate<IngredientItem> { item in
            item.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        ingredient != original.ingredient || amount != original.amount || unit != original.unit
    }
    
    func save() {
        original.ingredient = ingredient
        original.amount = amount
        original.unit = unit
    }
    
    func delete() {
        delete(original)
    }
}
