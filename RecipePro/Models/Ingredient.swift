//
//  Ingredient.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData

@Model
class IngredientItem: Identifiable {
    let id: UUID
    var ingredient: Ingredient
    var amount: Double
    
    var name: String {
        ingredient.name
    }
    
    init(id: UUID, ingredient: Ingredient, amount: Double) {
        self.id = id
        self.ingredient = ingredient
        self.amount = amount
    }
}

@Model
class Ingredient: Identifiable {
    let id: UUID
    var name: String
    var tags: [Tag]
    
    init(name: String, tags: [Tag]) {
        self.id = UUID()
        self.name = name
        self.tags = tags
    }
    
    init() {
        self.id = UUID()
        self.name = ""
        self.tags = []
    }
}
