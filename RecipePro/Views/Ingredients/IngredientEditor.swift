//
//  AddIngredient.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import SwiftData
import SwiftUI

@MainActor
struct IngredientEditor: View {
    @State private var keyboardActive = false
    
    @Bindable var vm: IngredientEditorViewModel
    var dismiss: () -> Void
    
    var body: some View {
        GeometryReader { geo in
            Color.clear
                .safeAreaInset(edge: .bottom) {
                    VStack {
                        VStack {
                            toolbar
                            textfield
                            
                            if !keyboardActive {
                                keypad
                                    .transition(.asymmetric(insertion: .move(edge: .bottom), removal: .identity))
                            }
                        }
                        .padding(.bottom)
                    }
                    .frame(width: geo.size.width * 0.9)
                    .background(Color.secondarySystemBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    .padding()
                }
                .onChange(of: geo.safeAreaInsets.bottom) { oldValue, newValue in
                    withAnimation {
                        keyboardActive = newValue > 50
                    }
                }
        }
    }
}

extension IngredientEditor {
    @ViewBuilder var toolbar: some View {
        HStack {
            Button("Cancel", action: { dismiss() })
            
            Spacer()
            
            Button("Save") {
                vm.save()
                dismiss()
            }
            .disabled(!vm.canSave)
        }
        .padding()
    }
    
    @ViewBuilder var textfield: some View {
        VStack {
            HStack {
                if vm.editIngredient.unit.isFractional {
                    Fraction(vm.editIngredient.amount)
                        .font(.system(size: 20))
                        .bold()
                        .foregroundColor(.themePrimary)
                } else {
                    Text(vm.editIngredient.amountString)
                        .font(.system(size: 20))
                        .bold()
                        .foregroundColor(.themePrimary)
                }
                
                Text(vm.editIngredient.unit.text)
                    .font(.system(size: 20))
                    .bold()
                    .foregroundColor(.themeSecondary)
            }
            
            TextField("Ingredient", text: $vm.editIngredient.name, axis: .vertical)
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .onChange(of: vm.editIngredient.name) {
                    if vm.editIngredient.name.contains("\n") {
                        vm.editIngredient.name.removeAll { $0 == "\n" }
                        hideKeyboard()
                    }
                }
        }
    }
    
    @ViewBuilder var units: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(UnitOfMeasure.allCases) { unit in
                    if unit != .none {
                        Button(action: { vm.selectUnit(unit) }) {
                            Text(unit.text)
                        }
                        .buttonStyle(.bordered)
                        .tint(vm.editIngredient.unit == unit ? .blue : .teal)
                    }
                }
            }
        }
        .padding(.horizontal)
    }
    
    @ViewBuilder var fractions: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(CommonFraction.allCases) { fraction in
                    Button(action: { vm.addFraction(fraction) }) {
                        Text(fraction.text)
                            .bold()
                    }
                    .buttonStyle(.bordered)
                    .tint(.accentColor)
                }
            }
        }
        .padding(.horizontal)
    }
    
    @ViewBuilder var keypad: some View {
        units
        
        if vm.editIngredient.unit.isFractional {
            fractions
        }
        
        Grid {
            GridRow {
                keypadButton(text: "1", action: { vm.addCharacter("1") })
                keypadButton(text: "2", action: { vm.addCharacter("2") })
                keypadButton(text: "3", action: { vm.addCharacter("3") })
            }
            
            GridRow {
                keypadButton(text: "4", action: { vm.addCharacter("4") })
                keypadButton(text: "5", action: { vm.addCharacter("5") })
                keypadButton(text: "6", action: { vm.addCharacter("6") })
            }
            
            GridRow {
                keypadButton(text: "7", action: { vm.addCharacter("7") })
                keypadButton(text: "8", action: { vm.addCharacter("8") })
                keypadButton(text: "9", action: { vm.addCharacter("9") })
            }
            
            GridRow {
                keypadButton(text: "0", action: { vm.addCharacter("0") })
                keypadButton(text: ".", action: { vm.addCharacter(".") })
                keypadButton(text: "delete", color: .themeRed, action: { vm.deleteCharacter() })
            }
        }
        .padding([.horizontal])
    }
    
    @ViewBuilder func keypadButton(text: String, color: Color = .accentColor, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(text)
                .font(.title3)
                .bold()
                .frame(minWidth: 60, maxWidth: .infinity)
                .frame(height: 20)
        }
        .buttonStyle(.bordered)
        .tint(color)
    }
}

struct IngredientEditorViewModifier: ViewModifier {
    @Binding var ingredient: IngredientEditorViewModel?
    
    func body(content: Content) -> some View {
        ZStack {
            content
            if let vm = ingredient {
                Color.black.opacity(0.3)
                    .onTapGesture { dismiss() }
                    .ignoresSafeArea()
                    .transition(.opacity)
                    .zIndex(2)
                
                IngredientEditor(vm: vm, dismiss: dismiss)
                    .transition(.move(edge: .bottom))
                    .zIndex(2)
            }
        }
        .animation(.default, value: ingredient)
    }
    
    func dismiss() { ingredient = nil }
}

extension View {
    @MainActor func ingredientEditor(ingredient: Binding<IngredientEditorViewModel?>) -> some View {
        modifier(IngredientEditorViewModifier(ingredient: ingredient))
    }
}

#Preview {
    let container = SwiftDataManager.container
    
    return NavigationStack {
        IngredientEditor(vm: IngredientEditorViewModel(recipe: EditableRecipe()), dismiss: {})
            .background(.black.opacity(0.3))
    }
    .modelContainer(container)
}
