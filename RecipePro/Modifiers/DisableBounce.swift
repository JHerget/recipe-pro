//
//  CustomUIScrollView.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/16/24.
//

import Foundation
import SwiftUI
import UIKit

struct DisableBounce: ViewModifier {
    func body(content: Content) -> some View {
        content
            .onAppear {
                UIScrollView.appearance().bounces = false
            }
            .onDisappear {
                UIScrollView.appearance().bounces = true
            }
    }
}

extension ScrollView {
    func disableBounce() -> some View {
        modifier(DisableBounce())
    }
}
