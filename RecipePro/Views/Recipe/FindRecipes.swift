//
//  FindRecipesView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct FindRecipes: View {
    @Environment(\.showMenu) private var showMenu
    @State private var viewModel: FindRecipesViewModel
    
    var body: some View {
        Text("Find Recipes")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MenuButton(action: showMenu)
                }
            }
    }
    
    init() {
        let viewModel = FindRecipesViewModel()
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    FindRecipes()
}
