//
//  RecipeListView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct RecipeList: View {
    @Environment(\.navigationPath) private var navigationPath
    @State private var viewModel = RecipeListViewModel()
    
    var body: some View {
        Text("Recipe List")
            .onTapGesture {
                navigationPath.append(Recipe())
            }
    }
}

#Preview {
    RecipeList()
}
