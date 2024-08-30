//
//  AddRecipeView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/16/24.
//

import SwiftData
import SwiftUI

@MainActor
struct RecipeEditor: View {
    @Bindable var vm: RecipeEditorViewModel
    
    @State private var test: Int? = 1
    
    var body: some View {
        ScrollView {
            RecipeImagePicker(imageData: $vm.editRecipe.imageData)
            nameField
            secondaryDetails
            recipeDetails
            relatedRecipes
            tags
        }
        .navigationTitle("Recipe")
        .navigationBarTitleDisplayMode(.inline)
        .scrollDismissesKeyboard(.interactively)
        .background(Color.systemGroupedBackground)
        .editorToolbar(model: vm)
        .ingredientEditor(ingredient: $vm.ingredientEditor)
    }
}

extension RecipeEditor {
    @ViewBuilder var nameField: some View {
        TextField("Grandma's Chocolate Pudding", text: $vm.editRecipe.name)
            .validate(message: NameError.empty.description, condition: vm.isEmptyAndChanged)
            .validate(message: NameError.notUnique.description, condition: !vm.isUnique)
            .font(.title2)
            .bold()
            .padding()
            .card()
            .sectionLabel("Recipe Name")
    }
    
    @ViewBuilder var secondaryDetails: some View {
        VStack {
            VStack {
                WheelPickerButton(title: "Servings", value: $vm.editRecipe.servings) {
                    ForEach(1...50, id: \.self) { serving in
                        Text("\(serving)").tag(Optional(serving))
                    }
                }
                Divider()
                TimePickerButton(title: "Prep Time", value: $vm.editRecipe.prepTime)
            }
            .padding()
        }
        .card()
        .padding(.horizontal)
    }
    
    @ViewBuilder var recipeDetails: some View {
        VStack {
            if !vm.editRecipe.ingredients.isEmpty {
                DynamicallySizedList(vm.editRecipe.ingredients.sorted()) { $ingredient in
                    HStack {
                        Button(action: { vm.deleteIngredient(ingredient) }) {
                            Image(systemName: .minusCircleFilled)
                        }
                        .foregroundColor(.themeRed)
                        .buttonStyle(.borderless)
                        
                        Button(action: { vm.editIngredient(ingredient) }) {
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
                        .buttonStyle(.borderless)
                        .foregroundColor(Color.systemLabel)
                    }
                }
            }
            
            addIngredientsButton
        }
        .sectionLabel("Ingredients")
        
        VStack {
            if !vm.editRecipe.instructions.isEmpty {
                DynamicallySizedList($vm.editRecipe.instructions, move: vm.reorderInstructions) { $instruction in
                    HStack {
                        Button {
                            hideKeyboard()
                            vm.deleteInstruction(instruction)
                        } label: {
                            Image(systemName: .minusCircleFilled)
                        }
                        .foregroundColor(.themeRed)
                        .padding(.trailing, 8)
                        .buttonStyle(.borderless)
                        
                        if vm.editMode == .active {
                            Text(instruction.text)
                        } else {
                            TextField("Preheat the oven...", text: $instruction.text, axis: .vertical)
                                .lineLimit(1...10)
                                .onChange(of: instruction.text) {
                                    if instruction.text.contains("\n") {
                                        instruction.text.removeAll { $0 == "\n" }
                                        hideKeyboard()
                                    }
                                }
                        }
                    }
                }
            }
            
            addInstructionButton
        }
        .sectionHeader {
            HStack {
                Text("Instructions")
                if vm.editRecipe.instructions.count > 1 {
                    Spacer()
                    Button(vm.editMode == .inactive ? "Reorder" : "Done") {
                        withAnimation(.none) {
                            vm.toggleEditMode()
                        }
                    }
                    .foregroundColor(.accentColor)
                }
            }
        }
        .environment(\.editMode, $vm.editMode)
    }
    
    @ViewBuilder var addIngredientsButton: some View {
        HStack {
            Button(action: { vm.editIngredient() }) {
                Label("Add Ingredient", systemImage: .carrot)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .tint(.accentColor)
        }
        .padding(5)
        .card()
    }
    
    @ViewBuilder var addInstructionButton: some View {
        HStack {
            Button(action: { vm.addInstruction() }) {
                Label("Add Instruction", systemImage: .plus)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .tint(.accentColor)
        }
        .padding(5)
        .card()
    }
    
    @ViewBuilder var relatedRecipes: some View {
        VStack(alignment: .leading) {
            WrappingHStack {
                ForEach(vm.editRecipe.related) { recipe in
                    NavigationLink(value: RecipeDetailsDestination(recipe: recipe)) {
                        TagItem(recipe.name, style: .button)
                    }
                }
            }
            .frame(maxWidth: .infinity, minHeight: 25, alignment: .leading)
            .padding(10)
            .card()
        }
        .sectionHeader {
            HStack {
                Text("Related Recipes")
                Spacer()
                NavigationLink(destination: RecipeListSelect(selected: $vm.editRecipe.related)) {
                    Text("Add Recipes")
                }
                .foregroundColor(.accentColor)
            }
        }
    }
    
    @ViewBuilder var tags: some View {
        VStack(alignment: .leading) {
            WrappingHStack {
                ForEach(vm.editRecipe.tags) { tag in
                    TagItem(tag.name)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 25, alignment: .leading)
            .padding(10)
            .card()
        }
        .sectionHeader {
            HStack {
                Text("Tags")
                Spacer()
                NavigationLink(destination: TagListSelect(vm: TagViewModel(), selected: $vm.editRecipe.tags)) {
                    Text("Add Tags")
                }
                .foregroundColor(.accentColor)
            }
        }
    }
}

extension View {
    @MainActor func recipeEditor(recipe: Binding<RecipeEditorViewModel?>) -> some View {
        sheet(item: recipe) { vm in
            NavigationStack {
                RecipeEditor(vm: vm)
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.container
    
    return NavigationStack {
        RecipeEditor(vm: RecipeEditorViewModel(recipe: Recipe.sampleRecipe))
    }
    .modelContainer(container)
}
