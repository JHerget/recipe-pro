//
//  TagItem.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/12/24.
//

import Foundation
import SwiftUI

enum TagStyle {
    case none, button
}

struct TagItem: View {
    let label: String
    let style: TagStyle
    
    var body: some View {
        Group {
            Text(label)
                .font(.subheadline)
                .padding(7)
        }
        .background(self.style == TagStyle.none ? Color.systemGray5 : Color.accentColor)
        .foregroundColor(self.style == TagStyle.none ? Color.systemSecondaryLabel : Color.white)
        .fontWeight(.bold)
        .clipShape(RoundedRectangle(cornerRadius: 5))
        .padding(3)
    }
    
    init(_ label: String, style: TagStyle = .none) {
        self.label = label
        self.style = style
    }
}

#Preview {
    VStack {
        TagItem("Hello World")
        TagItem("Hello World", style: .button)
    }
}
