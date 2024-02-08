//
//  Constants.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/26/24.
//

import Foundation
import SwiftUI

struct Constants {
    struct Layout {
        static let MenuWidth = CGFloat(300)
    }
    
    struct Colors {
        static let PrimaryColor = Color(red: 0.32, green: 0.44, blue: 0.65)
        static let SecondaryColor = Color(red: 0.43, green: 0.53, blue: 0.76)
    }
    
    struct Icons {
        static let Recipes = "book.pages"
        static let Calendar = "calendar"
        static let ShoppingList = "list.bullet.rectangle.portrait"
        static let FindRecipes = "doc.text.magnifyingglass"
        static let Settings = "gearshape"
        static let Hamburger = "line.3.horizontal"
        static let Groceries = "cart"
        static let Ingredient = "leaf"
    }
}
