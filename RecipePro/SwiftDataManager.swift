//
//  SwiftDataManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/20/24.
//

import Foundation
import SwiftData

@MainActor
final class SwiftDataManager {
    static var SampleTags = [
        Tag("Produce"),
        Tag("Meat"),
        Tag("Frozen"),
        Tag("Fish"),
        Tag("Dairy")
    ]
    
    static var SampleIngredients = [
        Ingredient(name: "Black Beans", tags: [Tag("Lentil")]),
        Ingredient(name: "Onion", tags: [Tag("Produce")]),
        Ingredient(name: "Green Onion", tags: [Tag("Produce")]),
        Ingredient(name: "Talapia", tags: [Tag("Fish"), Tag("Frozen")]),
        Ingredient(name: "Milk", tags: [Tag("Dairy")])
    ]
    
    static let AppContainer: ModelContainer = {
        do {
            let schema = Schema([Recipe.self, RecipePart.self, Tag.self, Ingredient.self, IngredientItem.self, Instruction.self])
            return try ModelContainer(for: schema)
        } catch {
            fatalError("Unable to create ModelContainer for RecipePro")
        }
    }()
    
    static let PreviewContainer: ModelContainer = {
        do {
            let schema = Schema([Recipe.self, RecipePart.self, Tag.self, Ingredient.self, IngredientItem.self, Instruction.self])
            let config = ModelConfiguration(isStoredInMemoryOnly: true)
            let container = try ModelContainer(for: schema, configurations: config)
            
            insertTestData(modelContext: container.mainContext)

            return container
        } catch {
            fatalError("Unable to create ModelContainer for RecipePro Previews")
        }
    }()
    
    static func insertTestData(modelContext: ModelContext) {
        for tag in SampleTags {
            modelContext.insert(tag)
        }
        
        for ingredient in SampleIngredients {
            modelContext.insert(ingredient)
        }
    }
}
