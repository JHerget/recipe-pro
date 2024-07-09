//
//  PickerColor.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/28/24.
//

import Foundation
import SwiftUI

@MainActor
struct SegmentAccented: ViewModifier {
    init() {
        UISegmentedControl.appearance().selectedSegmentTintColor = UIColor(Color.accentColor)
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .selected)
    }
    
    func body(content: Content) -> some View {
        content
            .pickerStyle(.segmented)
    }
}

extension Picker {
    @MainActor func segmentAccented() -> some View {
        modifier(SegmentAccented())
    }
}
