//
//  AddItemToolbar.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/11/24.
//

import Foundation
import SwiftUI

struct AddItemToolbar: ViewModifier {
    var action: () -> Void
    
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        action()
                    } label: {
                        Image(systemName: Constants.Icons.Add)
                    }
                }
            }
    }
}

extension View {
    func addItemToolbar(action: @escaping () -> Void) -> some View {
        modifier(AddItemToolbar(action: action))
    }
}
