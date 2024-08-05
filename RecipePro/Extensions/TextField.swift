//
//  TextField.swift
//  RecipePro
//
//  Created by Jordan Herget on 8/2/24.
//

import Foundation
import SwiftUI

extension TextField {
    func title(_ title: String) -> some View {
        HStack {
            Text(title)
                .font(.headline)
                .fontWeight(.medium)
            self
                .multilineTextAlignment(.trailing)
        }
    }
}
