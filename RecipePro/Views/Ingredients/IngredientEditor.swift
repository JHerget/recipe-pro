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
                                    .transition(.move(edge: .bottom))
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
        TextField("Ingredient", text: $vm.editIngredient.name)
            .font(.title)
            .bold()
            .multilineTextAlignment(.center)
    }
    
    @ViewBuilder var keypad: some View {
        Grid {
            GridRow {
                keypadButton()
                keypadButton()
                keypadButton()
                keypadButton()
            }
            
            GridRow {
                keypadButton()
                keypadButton()
                keypadButton()
                keypadButton()
            }
            
            GridRow {
                keypadButton()
                keypadButton()
                keypadButton()
                keypadButton()
            }
            
            GridRow {
                keypadButton()
                keypadButton()
                keypadButton()
                keypadButton()
            }
        }
    }
    
    @ViewBuilder func keypadButton() -> some View {
        Button(action: {}) {
            Text("Test")
        }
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
