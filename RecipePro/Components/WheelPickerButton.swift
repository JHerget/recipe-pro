//
//  WheelPickerButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 8/13/24.
//

import Foundation
import SwiftUI

struct WheelPickerButton<T: Hashable, Content: View>: View {
    @State private var isPresented = false
    
    var title: LocalizedStringKey
    var placeholder: LocalizedStringKey = "Optional"
    @Binding var value: T?
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
                .fontWeight(.medium)
                .foregroundColor(.systemLabel)
            
            Button(action: { isPresented = true }) {
                if let value {
                    Text("\(value)")
                } else {
                    Text(placeholder)
                        .foregroundColor(.systemGray3)
                }
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            
        }
        .wheelPickerSheet(isPresented: $isPresented, value: $value, content: content)
    }
}

struct TimePickerButton: View {
    @State private var isPresented = false
    
    var title: LocalizedStringKey
    var placeholder: LocalizedStringKey = "Optional"
    @Binding var value: Time
    
    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
                .fontWeight(.medium)
                .foregroundColor(.systemLabel)
            
            Button(action: { isPresented = true }) {
                if value.hasValue {
                    Text(value.string)
                } else {
                    Text(placeholder)
                        .foregroundColor(.systemGray3)
                }
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            
        }
        .timePickerSheet(isPresented: $isPresented, value: $value)
    }
}

#Preview {
    WheelPickerButton(title: "Title", value: .constant(Optional(5))) {
        ForEach(1...10, id: \.self) { num in
            Text("\(num)")
        }
    }
    .padding()
}
