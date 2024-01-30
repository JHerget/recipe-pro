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
    let id = UUID()
    var name: String
    @Attribute(.externalStorage) var imageData: Data?
    var tags: [Tag]
    var parts: [RecipePart]
    
    var image: Image {
        if let data = imageData {
            if let image = UIImage(data: data) {
                return Image(uiImage: image)
            }
        }
        
        return Image(systemName: "photo.circle.fill")
    }
    
    init(name: String, imageData: Data?, tags: [Tag], parts: [RecipePart]) {
        self.name = name
        self.imageData = imageData
        self.tags = tags
        self.parts = parts
    }
    
    init() {
        self.name = ""
        self.imageData = nil
        self.tags = []
        self.parts = []
    }
}

@Model
class RecipePart: Identifiable {
    let id = UUID()
    var ingredients: [IngredientItem]
    var instructions: [Instruction]
    
    init(ingredients: [IngredientItem], instructions: [Instruction]) {
        self.ingredients = ingredients
        self.instructions = instructions
    }
}
