//
//  Validate.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/4/24.
//

import Foundation
import SwiftUI

struct Validate: ViewModifier {
    var errorMessage: String
    var showError: Bool
    
    func body(content: Content) -> some View {
        VStack(alignment: .leading) {
            content
            
            if showError {
                Text(errorMessage)
                    .font(.subheadline)
                    .foregroundStyle(.red)
            }
        }
    }
}

extension View {
    func validate(message: String, condition: Bool) -> some View {
        modifier(Validate(errorMessage: message, showError: condition))
    }
}
