//
//  ShoppingListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct ShoppingList: View {
    @State private var viewModel = ShoppingListViewModel()
    
    var body: some View {
        Text("Shopping List")
    }
}

#Preview {
    ShoppingList()
}
