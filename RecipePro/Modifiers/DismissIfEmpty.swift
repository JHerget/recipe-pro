//
//  DismissIfEmpty.swift
//  RecipePro
//
//  Created by Jordan Herget on 9/2/24.
//

import Foundation
import SwiftUI

struct DismissIfEmpty: ViewModifier {
    @Environment(\.dismiss) private var dismiss
    
    var isEmpty: Bool
    
    func body(content: Content) -> some View {
        content
            .onChange(of: isEmpty) { oldValue, newValue in
                if newValue {
                    dismiss()
                }
            }
    }
}

extension View {
    func dismissIfEmpty(isEmpty: Bool) -> some View {
        modifier(DismissIfEmpty(isEmpty: isEmpty))
    }
}
