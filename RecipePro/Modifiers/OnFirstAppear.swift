//
//  OnFirstAppear.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/25/24.
//

import Foundation
import SwiftUI

struct OnFirstAppear: ViewModifier {
    @State private var hasAppeared = false
    var action: () -> Void
    
    func body(content: Content) -> some View {
        content
            .onAppear {
                if !hasAppeared {
                    hasAppeared = true
                    action()
                }
            }
    }
}

extension View {
    func onFirstAppear(_ action: @escaping () -> Void) -> some View {
        modifier(OnFirstAppear(action: action))
    }
}
