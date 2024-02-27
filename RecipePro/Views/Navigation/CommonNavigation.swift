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
                .navigationDestination(for: IngredientListDestination.self) { _ in
                    IngredientList()
                }
                .navigationDestination(for: TagListEditDestination.self) { _ in
                    TagListEdit()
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
