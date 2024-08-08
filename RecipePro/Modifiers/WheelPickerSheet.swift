//
//  WheelPickerSheet.swift
//  RecipePro
//
//  Created by Jordan Herget on 8/7/24.
//

import Foundation
import SwiftUI

struct WheelPickerSheet: ViewModifier {
    @Environment(\.dismiss) private var dismiss
    
    @Binding var recipe: EditableRecipe
    @Binding var showPicker: Bool
    
    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $showPicker) {
                NavigationStack {
                    Picker("Servings", selection: $recipe.servings) {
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
                            Button(action: { recipe.servings = nil }) {
                                Text("Clear")
                            }
                        }
                    }
                }
                .presentationDetents([.height(200)])
            }
    }
}

extension View {
    func wheelPicker(isShowing: Binding<Bool>, ) -> some View {
        modifier(WheelPickerSheet())
    }
}
