//
//  Recipe.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData
import SwiftUI

@Model
class Recipe: Identifiable {
    let id: UUID
    var name: String
    var image: Image
    var tags: [Tag]
    var parts: [RecipePart]
    
    init(id: UUID, name: String, image: Image, tags: [Tag], parts: [RecipePart]) {
        self.id = id
        self.name = name
        self.image = image
        self.tags = tags
        self.parts = parts
    }
}

@Model
class RecipePart: Identifiable {
    let id: UUID
    var ingredients: [IngredientItem]
    var instructions: [Instruction]
    
    init(id: UUID, ingredients: [IngredientItem], instructions: [Instruction]) {
        self.id = id
        self.ingredients = ingredients
        self.instructions = instructions
    }
}
