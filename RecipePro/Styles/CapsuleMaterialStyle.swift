//
//  CapsuleMaterialStyle.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/19/24.
//

import Foundation
import SwiftUI

struct CapsuleMaterialStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.vertical, 7)
            .padding(.horizontal, 11)
            .background(.regularMaterial)
            .clipShape(Capsule())
            .foregroundColor(.accentColor)
    }
}

extension ButtonStyle where Self == CapsuleMaterialStyle {
    static var capsuleMaterial: CapsuleMaterialStyle {
        CapsuleMaterialStyle()
    }
}
