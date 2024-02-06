//
//  ShoppingListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct ShoppingList: View {
    @Environment(\.showMenu) private var showMenu
    @State private var viewModel: ShoppingListViewModel
    
    var body: some View {
        Text("Shopping List")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MenuButton(action: showMenu)
                }
            }
    }
    
    init() {
        let viewModel = ShoppingListViewModel()
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    ShoppingList()
}
