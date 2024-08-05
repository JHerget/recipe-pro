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
    @State private var isScrolling = false
    
    @Environment(\.dismiss) private var dismiss
    @Bindable var vm: RecipeDetailsViewModel
    
    var body: some View {
        ScrollView {
            VStack {
                recipePhoto
                titleAndActions
                recipeDetails
                relatedRecipes
                tags
            }
            .background(GeometryReader { geo in
                Color.clear
                    .onChange(of: geo.frame(in: .global).minY) { oldValue, newValue in
                        isScrolling = newValue < 0 ? true : false
                    }
            })
        }
        .ignoresSafeArea(edges: .top)
        .padding(.bottom)
        .background(Color.systemGroupedBackground)
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .top, content: toolbarItems)
        .recipeEditor(recipe: $vm.editor)
    }
}

extension RecipeDetails {
    @ViewBuilder var recipePhoto: some View {
        Group {
            if let image = vm.recipe.image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                Color.themePrimary
                    .aspectRatio(contentMode: .fill)
            }
        }
        .frame(maxHeight: 350)
        .clipped()
    }
    
    @ViewBuilder var titleAndActions: some View {
        VStack {
            HStack {
                VStack(alignment: .leading) {
                    Text(vm.recipe.name)
                        .font(.title2)
                        .fontWeight(.medium)
                        .fixedSize(horizontal: false, vertical: true)

                    HStack {
                        Group {
                            if let servings = vm.recipe.servings {
                                Divider()
                                Label("\(servings)", systemImage: .personFilled2)
                            }
                            if let prepTime = vm.recipe.prepTime {
                                Divider()
                                Label("\(prepTime)", systemImage: .clockFilled)
                            }
                            if let calories = vm.recipe.calories {
                                Divider()
                                Label("\(calories)", systemImage: .flameFilled)
                            }
                        }
                    }
                    .foregroundColor(.systemGray2)
                    .font(.footnote)
                    .bold()
                }
                
                Spacer()
                
                FavoriteButton(isFavorite: $vm.recipe.isFavorite)
                    .frame(maxHeight: .infinity)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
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
    
    @ViewBuilder var recipeDetails: some View {
        if !vm.recipe.ingredients.isEmpty {
            DynamicallySizedList(vm.recipe.ingredients.sorted()) { $ingredient in
                HStack {
                    Text(ingredient.name)
                    Spacer()
                    if ingredient.unit.isFractional {
                        Fraction(ingredient.amount)
                    } else {
                        Text("\(ingredient.amount.formattedString())")
                    }
                    Text("\(ingredient.unit.text)")
                }
            }
            .sectionLabel("Ingredients")
        }
        
        if !vm.recipe.instructions.isEmpty {
            VStack {
                ForEach(vm.recipe.instructions.sorted()) { instruction in
                    HStack {
                        Text("\(instruction.orderNumber)")
                            .frame(width: 25, height: 25)
                            .background(Color.themeTertiary)
                            .foregroundColor(.themePrimary)
                            .font(.system(size: 15))
                            .bold()
                            .clipShape(Circle())
                            .frame(maxHeight: .infinity, alignment: .top)
                            .padding(.trailing, 8)
                        
                        Text(instruction.text)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .card()
                }
            }
            .sectionLabel("Instructions")
        }
    }
    
    @ViewBuilder var relatedRecipes: some View {
        VStack(alignment: .leading) {
            WrappingHStack {
                ForEach(vm.recipe.related) { recipe in
                    NavigationLink(value: RecipeDetailsDestination(recipe: recipe)) {
                        TagItem(recipe.name, style: .button)
                    }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 25, alignment: .leading)
            .padding(10)
            .card()
        }
        .sectionLabel("Related Recipes")
    }
    
    @ViewBuilder var tags: some View {
        VStack(alignment: .leading) {
            WrappingHStack {
                ForEach(vm.recipe.tags) { tag in
                    TagItem(tag.name)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 25, alignment: .leading)
            .padding(10)
            .card()
        }
        .sectionLabel("Tags")
    }
    
    @ViewBuilder func toolbarItems() -> some View {
        HStack {
            Button(action: { dismiss() }) {
                HStack {
                    Image(systemName: .chevronLeft)
                    Text("Back")
                }
                .bold()
            }
            .buttonStyle(.capsuleMaterial)
            Spacer()
            Button("Edit", action: { vm.editRecipe() })
                .buttonStyle(.capsuleMaterial)
                .bold()
        }
        .padding([.horizontal, .bottom])
        .if(isScrolling) {
            $0.background(.regularMaterial)
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return ModalCommonNavigation {
        RecipeDetails(vm: RecipeDetailsViewModel(recipe: Recipe.sampleRecipe))
            .navigationBarBackButton(background: .visible)
    }
    .modelContainer(container)
}
