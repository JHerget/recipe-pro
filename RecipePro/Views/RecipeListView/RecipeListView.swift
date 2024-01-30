//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct RecipeListView: View {
    var body: some View {
        NavigationStack {
            Text("Recipe List")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        MenuButton()
                    }
                }
                .navigationDestination(for: Recipe.self) { recipe in
                    AddRecipeView(recipe: recipe)
                }
        }
    }
}

#Preview {
    RecipeListView()
}
