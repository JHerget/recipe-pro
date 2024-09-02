//
//  IngredientItem.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/8/24.
//

import Foundation
import SwiftData

@Model
class Ingredient: Codable {
    enum CodingKeys: CodingKey {
        case name, amount, unit
    }
    
    var name: String
    var amount: Float
    var unit: UnitOfMeasure
    
    init(name: String = "", amount: Float = 0, unit: UnitOfMeasure = .item) {
        self.name = name
        self.amount = amount
        self.unit = unit
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        amount = try container.decode(Float.self, forKey: .amount)
        unit = try container.decode(UnitOfMeasure.self, forKey: .unit)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(amount, forKey: .amount)
        try container.encode(unit, forKey: .unit)
    }
}

extension Ingredient: Equatable {
    static func ==(lhs: Ingredient, rhs: Ingredient) -> Bool {
        lhs.name == rhs.name
    }
}

@MainActor
@Observable
class EditableIngredient: Identifiable {
    let original: Ingredient
    
    let id = UUID()
    var name: String
    var amountBuffer = [String]()
    var unit: UnitOfMeasure
    
    var isNameChanged: Bool {
        name != original.name
    }
    
    var amount: Float {
        Float(amountString) ?? 0
    }
    
    var amountString: String {
        amountBuffer.joined()
    }
    
    init(for ingredient: Ingredient) {
        original = ingredient
        
        if original.amount > 0 {
            amountBuffer = original.amount.truncatingRemainder(dividingBy: 1) == 0
            ? String(Int(original.amount)).map { String($0) }
            : String(original.amount).map { String($0) }
        }
        
        name = original.name
        unit = original.unit
    }
    
    init() {
        original = Ingredient()
        name = original.name
        unit = original.unit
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
        let results = fetch(predicate: #Predicate<Ingredient> { item in
            item.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        name != original.name || amount != original.amount || unit != original.unit
    }
    
    func save() {
        original.name = name.capitalized(with: .current).trimmingCharacters(in: .whitespacesAndNewlines)
        original.amount = amount
        original.unit = unit
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
