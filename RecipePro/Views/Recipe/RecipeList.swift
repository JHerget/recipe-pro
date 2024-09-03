//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

@MainActor
struct RecipeList<Content: View>: View {
    @Bindable var vm: RecipeViewModel
    var sortBy: ((Recipe, Recipe) -> Bool)?
    @ViewBuilder var content: (Recipe) -> Content
    
    var body: some View {
        VStack {
            List(filteredSortedRecipes) { recipe in
                content(recipe)
                    .contextMenu {
                        Button(action: { vm.favoriteRecipe(recipe) }) {
                            Label(recipe.isFavorite ? "Unfavorite" : "Favorite", systemImage: .heart)
                        }
                        
                        Button(action: { vm.selectRecipe(recipe) }) {
                            Label("Edit", systemImage: .highlighter)
                        }
                    }
            }
        }
        .searchable(text: $vm.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Recipe name")
        .overlay { contentUnavailable }
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                HStack(spacing: 0) {
                    Text("Recipe")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.themePrimary)
                    
                    Text("Pro")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.themeSecondary)
                    
                    Image(.ingredientsMany)
                        .resizable()
                        .frame(width: 44, height: 44)
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { vm.selectRecipe() }) {
                    Image(systemName: .plus)
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: AppSettingsDestination()) {
                    Image(systemName: .gear)
                        .foregroundColor(.systemGray)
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
    
    var filteredSortedRecipes: [Recipe] {
        if let sortBy {
            return vm.filteredRecipes.sorted(by: sortBy)
        }
        
        return vm.filteredRecipes
    }
}

#Preview {
    let container = SwiftDataManager.container
    
    return NavigationStack {
        RecipeList(vm: RecipeViewModel()) { recipe in
            NavigationLink(value: RecipeDetailsDestination(recipe: Recipe.sampleRecipe)) {
                RecipeListItem(recipe: Recipe.sampleRecipe)
            }
        }
    }
    .modelContainer(container)
}
