//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct RecipeList: View {
    @Environment(\.showMenu) private var showMenu
    @State private var viewModel: RecipeListViewModel
    
    var body: some View {
        Text("Recipe List")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MenuButton(action: showMenu)
                }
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
