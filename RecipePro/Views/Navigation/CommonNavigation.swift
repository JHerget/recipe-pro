//
//  CommonNavigation.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/1/24.
//

import Foundation
import SwiftUI

struct CommonNavigation<Content: View>: View {
    @Binding var path: NavigationPath
    @ViewBuilder let content: () -> Content
    
    var body: some View {
        NavigationStack(path: $path) {
            content()
                .navigationDestination(for: Recipe.self) { recipe in
                    AddRecipe()
                }
                .environment(\.navigationPath, .init(path: $path))
        }
    }
}
