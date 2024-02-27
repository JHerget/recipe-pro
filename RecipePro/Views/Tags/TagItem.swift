//
//  TagItem.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/12/24.
//

import Foundation
import SwiftUI

struct TagItem: View {
    let label: String
    
    var body: some View {
        Group {
            Text(label)
                .font(.subheadline)
                .padding(7)
        }
        .background(.gray.opacity(0.2))
        .foregroundColor(.gray)
        .fontWeight(.bold)
        .clipShape(RoundedRectangle(cornerRadius: 5))
        .padding(3)
    }
    
    init(_ label: String) {
        self.label = label
    }
}

#Preview {
    TagItem("Hello World")
}
