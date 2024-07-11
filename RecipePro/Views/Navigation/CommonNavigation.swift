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
                .navigationDestination(for: IngredientListEditDestination.self) { _ in
                    IngredientListEdit(vm: IngredientViewModel())
                        .navigationBarBackButton()
                }
                .navigationDestination(for: TagListEditDestination.self) { _ in
                    TagListEdit(vm: TagViewModel())
                        .navigationBarBackButton()
                }
                .navigationDestination(for: RecipeDetailsDestination.self) {
                    RecipeDetails(vm: RecipeDetailsViewModel(recipe: $0.recipe))
                        .navigationBarBackButton(background: .visible)
                }
                .navigationDestination(for: RecipeListDetailsDestination.self) { _ in
                    RecipeListDetails(vm: RecipeViewModel())
                        .navigationBarBackButton(background: .visible)
                }
                .environment(\.navigationPath, .init(path: $path))
        }
    }
}

struct ModalCommonNavigation<Content: View>: View {
    @State private var path = NavigationPath()
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        CommonNavigation(path: $path, content: content)
    }
}
