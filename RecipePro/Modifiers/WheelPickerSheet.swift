//
//  WheelPickerSheet.swift
//  RecipePro
//
//  Created by Jordan Herget on 8/13/24.
//

import Foundation
import SwiftUI

struct WheelPickerSheet<T: Hashable, PickerContent: View>: ViewModifier {
    @Binding var isPresented: Bool
    @Binding var value: T?
    @ViewBuilder var pickerContent: () -> PickerContent
    
    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented) {
                NavigationStack {
                    Picker("Select a value", selection: $value) {
                        pickerContent()
                    }
                    .pickerStyle(.wheel)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Clear", action: { value = nil })
                        }
                        
                        ToolbarItem(placement: .topBarTrailing) {
                            Button(action: { isPresented.toggle() }, label: { Text("Done").bold() })
                        }
                    }
                }
                .presentationDetents([.height(200)])
            }
    }
}

extension View {
    func wheelPickerSheet<T: Hashable, Content: View>(isPresented: Binding<Bool>, value: Binding<T?>, @ViewBuilder _ content: @escaping () -> Content) -> some View {
        modifier(WheelPickerSheet(isPresented: isPresented, value: value, pickerContent: content))
    }
}
