//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

@MainActor
struct RecipeList: View {
    @Bindable var vm = RecipeViewModel()
    
    var body: some View {
        VStack {
            List(vm.filteredRecipes) { recipe in
                NavigationLink(value: RecipeDetailsDestination(recipe: recipe)) {
                    RecipeListItem(recipe: recipe)
                }
                .contextMenu {
                    Button(recipe.isFavorite ? "Unfavorite" : "Favorite") { vm.favoriteRecipe(recipe) }
                    Button("Edit") { vm.selectRecipe(recipe) }
                    Button("Delete", role: .destructive) { vm.deleteRecipe(recipe) }
                }
            }
        }
        .navigationTitle("All Recipes")
        .navigationBarTitleDisplayMode(.large)
        .searchable(text: $vm.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Recipe name")
        .overlay { contentUnavailable }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { vm.selectRecipe() }) {
                    Image(systemName: .plus)
                }
            }
        }
        .recipeEditor(recipe: $vm.recipeEditor)
    }
}

extension RecipeList {
    @ViewBuilder var contentUnavailable: some View {
        if vm.recipes.isEmpty {
            ContentUnavailableView {
                Label("No recipes", systemImage: .bookPagesFilled)
            } description: {
                Text("Add a recipe to view it here")
            }
        } else if vm.filteredRecipes.isEmpty {
            ContentUnavailableView {
                Label("No Results", systemImage: .magnifyingGlass)
            } description: {
                Text("Check the spelling or try a new search.")
                Button("Add new recipe \"\(vm.searchText)\"") {
                    hideKeyboard()
                    vm.quickAddRecipe(name: vm.searchText)
                }
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        NavigationStack {
            RecipeList()
        }
    }
    .modelContainer(container)
}
