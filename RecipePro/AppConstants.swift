//
//  Constants.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/26/24.
//

import Foundation
import SwiftUI

struct Constants {
    struct Colors {
        static let PrimaryColor = Color(red: 0.32, green: 0.44, blue: 0.65)
        static let SecondaryColor = Color(red: 0.43, green: 0.53, blue: 0.76)
    }
    
    struct Icons {
        static let Recipes = "book.pages"
        static let RecipesFilled = "book.pages.fill"
        static let Calendar = "calendar"
        static let ShoppingList = "list.bullet.rectangle.portrait"
        static let FindRecipes = "doc.text.magnifyingglass"
        static let Settings = "gearshape"
        static let Groceries = "cart"
        static let Ingredient = "carrot"
        static let IngredientFilled = "carrot.fill"
        static let Tag = "tag"
        static let TagCircleFilled = "tag.circle.fill"
        static let TagFilled = "tag.fill"
        static let Add = "plus"
        static let AddFilled = "plus.circle.fill"
        static let XFilled = "xmark.circle.fill"
        static let Checkmark = "checkmark"
        static let PhotoRectangleFilled = "photo.fill.on.rectangle.fill"
        static let PhotoFilled = "photo.circle.fill"
        static let PencilFilled = "pencil.circle.fill"
        static let ChevronUp = "chevron.up"
        static let ChevronDown = "chevron.down"
        static let ChevronLeft = "chevron.left"
        static let ChevronRight = "chevron.right"
        static let MinusCircleFilled = "minus.circle.fill"
        static let Trash = "trash"
        static let EllipsisCircle = "ellipsis.circle"
        static let AddNote = "note.text.badge.plus"
        static let MagnifyingGlass = "magnifyingglass"
    }
}

enum UnitOfMeasure: String, CaseIterable, Identifiable, Codable {
    case teaspoon
    case tablespoon
    case fluidOunce = "Fluid Ounce"
    case cup
    case pint
    case quart
    case gallon
    case ounce
    case pound
    case gram
    case pinch
    case none
    
    var id: String {
        rawValue
    }
    
    func isFractional() -> Bool {
        switch self {
        case .teaspoon, .tablespoon, .cup:
            return true
        default:
            return false
        }
    }
}
