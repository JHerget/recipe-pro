//
//  View.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/13/24.
//

import Foundation
import SwiftUI
import UIKit

extension View {
    func card(cornerRadius: CGFloat = 12) -> some View {
        background(Color.secondarySystemGroupedBackground)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
    }
    
    @MainActor func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    
    @ViewBuilder func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if(condition) {
            transform(self)
        } else {
            self
        }
    }
}
