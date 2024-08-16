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

struct TimePickerSheet: ViewModifier {
    @Binding var isPresented: Bool
    @Binding var value: Time
    
    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented) {
                NavigationStack {
                    HStack(spacing: 0) {
                        Picker("Hours", selection: $value.hour) {
                            ForEach(0...100, id: \.self) { hour in
                                Text("\(hour) hr")
                            }
                        }
                        .pickerStyle(.wheel)
                        .clipShape(.rect.offset(x: -16))
                        .padding(.trailing, -16)
                        
                        Picker("Minutes", selection: $value.min) {
                            ForEach(0...59, id: \.self) { min in
                                Text("\(min) min")
                            }
                        }
                        .pickerStyle(.wheel)
                        .clipShape(.rect.offset(x: 16))
                        .padding(.leading, -16)
                    }
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Clear", action: { value.reset() })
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
    func wheelPickerSheet<T: Hashable, Content: View>(isPresented: Binding<Bool>, value: Binding<T?>, @ViewBuilder content: @escaping () -> Content) -> some View {
        modifier(WheelPickerSheet(isPresented: isPresented, value: value, pickerContent: content))
    }
    
    func timePickerSheet(isPresented: Binding<Bool>, value: Binding<Time>) -> some View {
        modifier(TimePickerSheet(isPresented: isPresented, value: value))
    }
}
