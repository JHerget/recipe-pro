//
//  RecipeListDetails.swift
//  RecipePro
//
//  Created by Jordan Herget on 7/11/24.
//

import Foundation
import SwiftUI

struct RecipeListDetailsDestination: Destination {}

@MainActor
struct RecipeListDetails: View {
    @Bindable var vm = RecipeViewModel()
    
    var body: some View {
        RecipeList(vm: vm) { recipe in
            NavigationLink(value: RecipeDetailsDestination(recipe: recipe)) {
                RecipeListItem(recipe: recipe)
            }
        }
    }
}

#Preview {
    NavigationStack {
        RecipeListDetails()
    }
}
