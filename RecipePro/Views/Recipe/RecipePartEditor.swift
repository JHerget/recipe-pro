//
//  EditRecipePart.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/16/24.
//

import SwiftUI

@MainActor
struct RecipePartEditor: View {
    @Bindable var vm: RecipeEditorViewModel
    @Binding var part: EditableRecipePart
    
    var body: some View {
        VStack {
            Text("Ingredients")
                .font(.title)
                .padding(.vertical)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack {
                ForEach($part.ingredients) { $ingredient in
                    HStack {
                        minusButton { removeIngredientItem(ingredient) }
                        
                        Text(ingredient.name)
                            .font(.title3)
                        
                        Spacer()
                        
                        if ingredient.unit.isFractional() {
                            FractionalTextField(value: $ingredient.amount)
                        } else {
                            TextField("2.75", value: $ingredient.amount, format: .float)
                                .frame(width: 75)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .multilineTextAlignment(.center)
                                .keyboardType(.decimalPad)
                        }
                        
                        Picker("Unit of Measure", selection: $ingredient.unit) {
                            ForEach(UnitOfMeasure.allCases) { unit in
                                Text(unit.rawValue.capitalized)
                                    .tag(unit)
                            }
                        }
                    }
                }
                
                selectIngredientsLink
                    .padding()
            }
            
            Text("Instructions")
                .font(.title)
                .padding(.vertical)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack {
                ForEach($part.instructions) { $instruction in
                    HStack {
                        minusButton { removeInstruction(instruction) }
                        
                        TextEditor(text: $instruction.text)
                            .frame(minHeight: 32)
                            .padding(4)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.secondary).opacity(0.5)
                            )
                    }
                }
                
                Button("Add Instruction", action: addInstruction)
                    .padding()
            }
        }
        .padding(.horizontal)
        .onFirstAppear {
            vm.setSelectedIngredients(part.ingredients)
        }
        .onChange(of: vm.selectedIngredients) {
            part.ingredients = vm.syncIngredients(part.ingredients)
        }
    }
}

extension RecipePartEditor {
    func removeIngredientItem(_ item: EditableIngredientItem) {
        part.ingredients.removeAll { $0.id == item.id }
        vm.selectedIngredients.removeAll { $0.id == item.ingredient.id }
    }
    
    func removeInstruction(_ instruction: EditableInstruction) {
        part.instructions.removeAll { $0.id == instruction.id }
    }
    
    func addInstruction() {
        part.instructions.append(EditableInstruction(for: Instruction()))
    }
    
    @ViewBuilder var selectIngredientsLink: some View {
        NavigationLink(destination: IngredientListSelect(selected: $vm.selectedIngredients)) {
            Text("Select Ingredients")
        }
    }
    
    @ViewBuilder func minusButton(action: @escaping () -> Void) -> some View {
        Button(role: .destructive) {
            action()
        } label: {
            Image(systemName: .minusCircleFilled)
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        RecipeEditor(vm: RecipeEditorViewModel())
    }
    .modelContainer(container)
}
