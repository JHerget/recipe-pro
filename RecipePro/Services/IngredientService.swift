//
//  IngredientService.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/20/24.
//

import Foundation
import SwiftData

protocol IngredientServiceProtocol {
    static var shared: IngredientService! { get }
    var ingredients: [Ingredient] { get }
    
    static func configure(modelContext: ModelContext)
    func addIngredient(_ ingredient: Ingredient)
    func removeIngredient(_ ingredient: Ingredient)
    func filterIngredients(by searchText: String) -> [Ingredient]
}

@Observable
class IngredientService: IngredientServiceProtocol {
    static var shared: IngredientService!
    
    private let modelContext: ModelContext
    var ingredients = [Ingredient]()
    
    private init(modelContext: ModelContext) {
        self.modelContext = modelContext
        fetchData()
    }
    
    static func configure(modelContext: ModelContext) {
        shared = IngredientService(modelContext: modelContext)
    }
    
    private func fetchData() {
        do {
            let descriptor = FetchDescriptor<Ingredient>(sortBy: [SortDescriptor(\.name)])
            ingredients = try modelContext.fetch(descriptor)
        } catch {
            print("Fetch failed!")
        }
    }
    
    func addIngredient(_ ingredient: Ingredient) {
        modelContext.insert(ingredient)
        fetchData()
    }
    
    func removeIngredient(_ ingredient: Ingredient) {
        modelContext.delete(ingredient)
        fetchData()
    }
    
    func filterIngredients(by searchText: String) -> [Ingredient] {
        if searchText.isEmpty {
            return []
        }
        
        return ingredients.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
}
