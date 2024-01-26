//
//  RecipeProApp.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/14/24.
//

import SwiftData
import SwiftUI

@main
struct RecipeProApp: App {
    let container: ModelContainer
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(container)
        }
    }
    
    init() {
        do {
            let schema = Schema([Recipe.self, RecipePart.self, Instruction.self, IngredientItem.self, Ingredient.self, Tag.self])
            container = try ModelContainer(for: schema)
        } catch {
            fatalError("Unable to create a ModelContainer for RecipePro")
        }
        
        IngredientService.configure(modelContext: container.mainContext)
    }
}
