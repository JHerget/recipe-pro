//
//  FindRecipesView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct FindRecipes: View {
    @Environment(\.menuManager) private var menuManager
    @State private var viewModel: FindRecipesViewModel
    
    var body: some View {
        NavigationStack {
            Text("Find Recipes")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        MenuButton(action: menuManager.showMenu)
                    }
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
