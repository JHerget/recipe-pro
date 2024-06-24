//
//  RecipeListItem.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/11/24.
//

import Foundation
import SwiftUI

struct RecipeListItem: View {
    var recipe: Recipe
    
    var body: some View {
        HStack {
            Image(uiImage: recipe.image ?? UIImage())
                .resizable()
                .frame(width: 50, height: 50)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Text(recipe.name)
            
            if recipe.isFavorite {
                Spacer()
                FavoriteIcon()
            }
        }
    }
}
