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
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [Recipe.self, RecipePart.self, Instruction.self, IngredientItem.self, Ingredient.self, Tag.self])
        }
    }
}
