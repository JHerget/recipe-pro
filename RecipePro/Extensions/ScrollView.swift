//
//  CustomUIScrollView.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/16/24.
//

import Foundation
import SwiftUI

extension ScrollView {
    @MainActor func disableBounce() -> some View {
        self
            .onAppear {
                UIScrollView.appearance().bounces = false
            }
            .onDisappear {
                UIScrollView.appearance().bounces = true
            }
    }
}
