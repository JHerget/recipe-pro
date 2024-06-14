//
//  RecipeDetails.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/13/24.
//

import Foundation
import SwiftData
import SwiftUI

struct RecipeDetailsDestination: Destination {
    let recipe: Recipe
}

struct RecipeDetails: View {
    @Bindable var vm: RecipeDetailsViewModel
    
    var body: some View {
        Text("Hello World")
    }
}

#Preview {
    let container = SwiftDataManager.container
    
    return NavigationStack {
        RecipeDetails(vm: RecipeDetailsViewModel(recipe: Recipe()))
    }
    .modelContainer(container)
}
