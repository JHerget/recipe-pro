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
    }
    
    func delete<T: PersistentModel>(_ model: T) {
        SwiftDataManager.context.delete(model)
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
    
    private let schema: [any PersistentModel.Type]
    private let modelContainer: ModelContainer
    private let modelContext: ModelContext
    
    static var container: ModelContainer {
        shared.modelContainer
    }
    
    static var context: ModelContext {
        shared.modelContext
    }
    
    init(
        schema: [any PersistentModel.Type] = .all,
        modelContainer: ModelContainer? = nil
    ) {
        self.schema = schema
        self.modelContainer = modelContainer ?? .forTypes(schema, memoryOnly: false)
        
        modelContext = self.modelContainer.mainContext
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
        [Recipe.self, RecipePart.self, Tag.self, Ingredient.self, IngredientItem.self]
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
}
