//
//  SwiftDataManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/20/24.
//

import Foundation
import SwiftData

protocol SwiftDataManaging {
    func insert<T: PersistentModel>(_ model: T)
    func delete<T: PersistentModel>(_ model: T)
    func fetch<T: PersistentModel>(predicate: Predicate<T>?, sortBy: [SortDescriptor<T>]) -> [T]
}

@MainActor
extension SwiftDataManaging {
    func insert<T: PersistentModel>(_ model: T) {
        SwiftDataManager.context.insert(model)
        try! SwiftDataManager.context.save()
    }
    
    func delete<T: PersistentModel>(_ model: T) {
        SwiftDataManager.context.delete(model)
        try! SwiftDataManager.context.save()
    }
    
    func fetch<T: PersistentModel>(predicate: Predicate<T>? = nil, sortBy: [SortDescriptor<T>] = []) -> [T] {
        do {
            let descriptor = FetchDescriptor<T>(predicate: predicate, sortBy: sortBy)
            
            return try SwiftDataManager.context.fetch(descriptor)
        } catch {
            print("Failed to fetch models")
            return []
        }
    }
}

@MainActor
struct SwiftDataManager {
    static let shared = SwiftDataManager()
    static let preview = SwiftDataManager(storedInMemory: true)
    
    private let schema: [any PersistentModel.Type]
    private let modelContainer: ModelContainer
    private let modelContext: ModelContext
    
    static var container: ModelContainer {
        shared.modelContainer
    }
    
    static var context: ModelContext {
        shared.modelContext
    }
    
    static var previewContainer: ModelContainer {
        preview.modelContainer
    }
    
    init(
        schema: [any PersistentModel.Type] = .all,
        modelContainer: ModelContainer? = nil,
        storedInMemory: Bool = false
    ) {
        self.schema = schema
        self.modelContainer = modelContainer ?? .forTypes(schema, memoryOnly: storedInMemory)
        
        modelContext = self.modelContainer.mainContext
        
        if storedInMemory {
            self.modelContainer.insertTestData()
        }
    }
}

@ModelActor
actor SwiftDataActor {
    func delete(for type: any PersistentModel.Type, with id: PersistentIdentifier) {
        if let model = self[id, as: type] {
            self.modelContext.delete(model)
            try! save()
        }
    }
    
    func insert(_ model: any PersistentModel) {
        self.modelContext.insert(model)
        try! save()
    }
    
    func fetch<T: PersistentModel>(_ descriptor: FetchDescriptor<T>) throws -> [T] {
        try self.modelContext.fetch(descriptor)
    }
    
    func save() throws {
        try self.modelContext.save()
    }
}

extension [any PersistentModel.Type] {
    static var all: [any PersistentModel.Type] {
        [Recipe.self, Tag.self, Ingredient.self, IngredientItem.self, Instruction.self]
    }
}

extension ModelContainer {
    static func forTypes(_ types: [any PersistentModel.Type], memoryOnly: Bool = false) -> ModelContainer {
        do {
            let schema = Schema(types)
            let config = ModelConfiguration(isStoredInMemoryOnly: memoryOnly)
            
            return try ModelContainer(for: schema, configurations: config)
        } catch {
            fatalError("Failed to create a ModelContainer.")
        }
    }
    
    @MainActor func insertTestData() {
        let ingredients1 = [
            IngredientItem(ingredient: Ingredient(name: "Water", tags: []), amount: 3.625, unit: .cup),
            IngredientItem(ingredient: Ingredient(name: "Salt", tags: []), amount: 1, unit: .pinch),
            IngredientItem(ingredient: Ingredient(name: "Carrot", tags: []), amount: 5, unit: .none),
            IngredientItem(ingredient: Ingredient(name: "Beef Broth", tags: []), amount: 6, unit: .cup),
            IngredientItem(ingredient: Ingredient(name: "Potato", tags: []), amount: 5, unit: .none),
            IngredientItem(ingredient: Ingredient(name: "Onion", tags: []), amount: 1, unit: .none)
        ]
        
        let instructions1 = [
            Instruction(text: "Wash, peel, and cube the potatoes and carrots and add them to the crock pot.", order: 1),
            Instruction(text: "Dice the onion and add it to the crock pot.", order: 2),
            Instruction(text: "Add the water and beef broth to the crock pot and mix it together. Add a pinch of salt.", order: 3),
            Instruction(text: "Cube the beef and add it to the crock pot.", order: 4),
            Instruction(text: "Cook everything on high for 3 hours.", order: 5)
        ]
        
        let ingredients2 = [
            IngredientItem(ingredient: Ingredient(name: "Flour", tags: []), amount: 3, unit: .cup),
            IngredientItem(ingredient: Ingredient(name: "Yeast", tags: []), amount: 1, unit: .pinch),
            IngredientItem(ingredient: Ingredient(name: "Butter", tags: []), amount: 5, unit: .none)
        ]
        
       let instructions2 = [
            Instruction(text: "Mix all of the ingredients together in a bowl.", order: 1),
            Instruction(text: "Cover the bowl with a rag and let it rise for 1 hour, or until doubled in size.", order: 2),
            Instruction(text: "Divide the dough into fist-sized balls and put on a cookie sheet.", order: 3),
            Instruction(text: "Cover the balls and let them rise for 30 additional minutes.", order: 4),
            Instruction(text: "Cook in the oven at 375 for 20 minutes.", order: 5)
        ]
        
        let tags = [
            Tag("Healthy", type: .ingredient),
            Tag("Mom's Recipes", type: .ingredient),
            Tag("Soup", type: .ingredient)
        ]
        
        let rolls = Recipe(name: "Buttery Rolls", servings: 6, prepTime: Time(hour: 1, min: 27), ingredients: ingredients2, instructions: instructions2)
        let stew = Recipe(name: "Potato Stew", servings: 8, prepTime: Time(hour: 3, min: 0), ingredients: ingredients1, instructions: instructions1, related: [rolls], tags: tags)
        
        self.mainContext.insert(stew)
        Recipe.sampleRecipe = stew
    }
}
