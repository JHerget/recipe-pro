//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct RecipeList: View {
    @Environment(\.menuManager) private var menuManager
    @State private var viewModel: RecipeListViewModel
    
    var body: some View {
        Text("Recipe List")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MenuButton(action: menuManager.showMenu)
                }
            }
            .onTapGesture {
                NavigationManager.shared.append(Recipe())
            }
    }
    
    init() {
        let viewModel = RecipeListViewModel()
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    RecipeList()
}
