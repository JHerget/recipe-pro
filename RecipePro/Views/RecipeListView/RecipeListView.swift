//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct RecipeListView: View {
    @Environment(\.menuManager) private var menuManager
    @State private var viewModel: ViewModel
    
    var body: some View {
        NavigationStack {
            Text("Recipe List")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        MenuButton(action: menuManager.showMenu)
                    }
                }
                .navigationDestination(for: Recipe.self) { recipe in
                    AddRecipeView(recipe: recipe)
                }
        }
    }
    
    init() {
        let viewModel = ViewModel()
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    RecipeListView()
}
