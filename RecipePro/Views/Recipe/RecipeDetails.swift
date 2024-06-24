//
//  RecipeDetails.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/13/24.
//

import Foundation
import SwiftData
import SwiftUI

struct RecipeDetailsDestination: Destination {
    let recipe: Recipe
}

@MainActor
struct RecipeDetails: View {
    @Bindable var vm: RecipeDetailsViewModel
    
    var body: some View {
        ScrollView {
            VStack {
                recipePhoto
                titleAndActions
                recipeSections
                tags
            }
        }
        .disableBounce()
        .ignoresSafeArea(edges: .top)
        .padding(.bottom)
        .background(Color.systemGroupedBackground)
        .toolbar(content: toolbarItems)
        .recipeEditor(recipe: $vm.editor)
    }
}

extension RecipeDetails {
    @ViewBuilder var recipePhoto: some View {
        Group {
            if let image = vm.recipe.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Color.themePrimary
            }
        }
        .frame(maxWidth: .infinity, minHeight: 350)
    }
    
    @ViewBuilder var titleAndActions: some View {
        VStack {
            HStack {
                Text(vm.recipe.name)
                    .font(.title2)
                    .bold()
                
                Spacer()
                
                FavoriteButton(isFavorite: $vm.recipe.isFavorite)
            }
            .padding()
            .card()
        }
        .padding([.horizontal, .top])
        
        HStack {
            Button(action: {}) {
                HeaderPrepareAction()
            }
            Button(action: {}) {
                HeaderPlanAction()
            }
            Button(action: {}) {
                HeaderShopAction()
            }
            Button(action: {}) {
                HeaderShareAction()
            }
        }
        .disabled(true)
        .padding(.horizontal)
    }
    
    @ViewBuilder var recipeSections: some View {
        if vm.recipe.parts.count > 1 {
            VStack(spacing: 0) {
                ForEach($vm.recipe.parts) { $part in
                    CollapsibleBox(name: part.name) {
                        recipeDetails(part)
                    }
                    
                    Divider()
                }
            }
            .card()
            .padding()
        } else if vm.recipe.parts.count == 1 {
            recipeDetails(vm.recipe.parts.first!)
        }
    }
    
    @ViewBuilder var tags: some View {
        VStack(alignment: .leading) {
            WrappingHStack {
                ForEach(vm.recipe.tags) { tag in
                    TagItem(tag.name)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 18, alignment: .leading)
            .padding(10)
            .card()
        }
        .sectionLabel("Tags")
    }
    
    @ViewBuilder func recipeDetails(_ part: RecipePart) -> some View {
        if !part.ingredients.isEmpty {
            DynamicallySizedList(vm.sortedIngredients(part.ingredients)) { ingredient in
                HStack {
                    Text(ingredient.name)
                    Spacer()
                    Text("\(Int(ingredient.amount))")
                    Text("\(ingredient.unit.text)")
                }
            }
            .sectionLabel("Ingredients")
        }
        
        if !part.instructions.isEmpty {
            DynamicallySizedList(vm.sortedInstructions(part.instructions)) { instruction in
                Text(instruction.text)
            }
            .sectionLabel("Instructions")
        }
    }
    
    @ToolbarContentBuilder func toolbarItems() -> some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button("Edit", action: { vm.editRecipe() })
                .buttonStyle(.capsuleMaterial)
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        RecipeDetails(vm: RecipeDetailsViewModel(recipe: Recipe.sampleRecipe))
            .navigationBarBackButton(background: .visible)
    }
    .modelContainer(container)
}
