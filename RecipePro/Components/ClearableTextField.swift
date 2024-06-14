//
//  ClearableTextField.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/17/24.
//

import SwiftUI

struct ClearableTextField: View {
    var placeholder: String
    @Binding var text: String
    
    var body: some View {
        TextField(placeholder, text: $text)
            .textFieldStyle(.roundedBorder)
            .highPriorityGesture(TapGesture())
            .overlay {
                HStack {
                    Spacer()
                    
                    Image(systemName: Constants.Icons.XFilled)
                        .padding(.trailing, 7)
                        .foregroundColor(.gray.opacity(0.6))
                        .onTapGesture {
                            text = ""
                        }
                }
            }
    }
    
    init(_ placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        _text = text
    }
}

#Preview {
    ClearableTextField("Test input", text: .constant("Test value"))
}
