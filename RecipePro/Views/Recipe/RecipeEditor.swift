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
    @Environment(\.dismiss) private var dismiss
    @Bindable var vm: RecipeEditorViewModel
    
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
        .background(Color.systemGroupedBackground)
        .editorToolbar(model: vm)
        .onChange(of: vm.selectedIngredients) { oldSelection, newSelection in
            vm.syncIngredients(old: oldSelection, new: newSelection)
        }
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
                HStack {
                    Text("Servings")
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(.black)
                    
                    Button(action: {
                        vm.showServingsPicker = true
                    }) {
                        if let servings = vm.editRecipe.servings {
                            Text("\(servings)")
                        } else {
                            Text("Optional")
                                .foregroundColor(.systemGray3)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .sheet(isPresented: $vm.showServingsPicker) {
                        NavigationStack {
                            Picker("Servings", selection: $vm.editRecipe.servings) {
                                ForEach(1...50, id: \.self) { serving in
                                    Text("\(serving)")
                                }
                            }
                            .pickerStyle(.wheel)
                            .toolbar {
                                ToolbarItem(placement: .topBarTrailing) {
                                    Button(action: { dismiss() }) {
                                        Text("Done")
                                            .bold()
                                    }
                                }
                                
                                ToolbarItem(placement: .topBarLeading) {
                                    Button(action: { vm.editRecipe.servings = nil }) {
                                        Text("Clear")
                                    }
                                }
                            }
                        }
                        .presentationDetents([.height(200)])
                    }
                }
                Divider()
                Button(action: {}) {
                    Text("Prep Time")
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    if let servings = vm.editRecipe.prepTime {
                        Text("\(servings)")
                    } else {
                        Text("Optional")
                            .foregroundColor(.systemGray3)
                    }
                }
                Divider()
                Button(action: {}) {
                    Text("Calories")
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(.black)
                    
                    Spacer()
                    
                    if let servings = vm.editRecipe.calories {
                        Text("\(servings)")
                    } else {
                        Text("Optional")
                            .foregroundColor(.systemGray3)
                    }
                }
            }
            .padding()
        }
        .keyboardType(.numberPad)
        .card()
        .padding(.horizontal)
    }
    
    @ViewBuilder var recipeDetails: some View {
        VStack {
            selectIngredientsButton
            
            if !vm.editRecipe.ingredients.isEmpty {
                DynamicallySizedList(vm.editRecipe.ingredients.sorted()) { $ingredient in
                    HStack {
                        Button(action: { vm.deleteIngredient(ingredient) }) {
                            Image(systemName: .minusCircleFilled)
                        }
                        .foregroundColor(.themeRed)
                        .buttonStyle(.borderless)
                        
                        Button(action: { }) {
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
        }
        .sectionLabel("Ingredients")
        
        VStack {
            addInstructionButton
            
            if !vm.editRecipe.instructions.isEmpty {
                DynamicallySizedList($vm.editRecipe.instructions, move: vm.reorderInstructions) { $instruction in
                    HStack {
                        Button(action: { vm.deleteInstruction(instruction) }) {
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
                        }
                    }
                }
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        if vm.canAddInstruction {
                            Button("New Instruction", action: { vm.addInstruction() })
                        }
                        
                        Button("Done", action: { hideKeyboard() })
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                }
            }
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
    
    @ViewBuilder var selectIngredientsButton: some View {
        NavigationLink(destination: IngredientListSelect(selected: $vm.selectedIngredients)) {
            Label("Select Ingredients", systemImage: .carrot)
                .frame(maxWidth: .infinity)
                .padding()
        }
        .card()
    }
    
    @ViewBuilder var addInstructionButton: some View {
        Button(action: { vm.addInstruction() }) {
            Label("Add Instruction", systemImage: .plus)
                .frame(maxWidth: .infinity)
                .padding()
        }
        .card()
        .disabled(!vm.canAddInstruction)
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
                NavigationLink(destination: TagListSelect(vm: TagViewModel(type: .recipe), selected: $vm.editRecipe.tags)) {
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
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        RecipeEditor(vm: RecipeEditorViewModel(recipe: Recipe.sampleRecipe))
    }
    .modelContainer(container)
}
