//
//  Constants.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/26/24.
//

import Foundation
import SwiftUI

enum UnitOfMeasure: String, CaseIterable, Identifiable, Codable {
    case item
    case cup
    case teaspoon
    case tablespoon
    case ounce
    case pound
    case gram
    case fluidOunce
    case pint
    case quart
    case gallon
    case pinch
    
    var id: String {
        rawValue
    }
    
    var text: String {
        switch self {
        case .teaspoon:
            return "Teaspoon"
        case .tablespoon:
            return "Tablespoon"
        case .fluidOunce:
            return "Fluid Ounce"
        case .cup:
            return "Cup"
        case .pint:
            return "Pint"
        case .quart:
            return "Quart"
        case .gallon:
            return "Gallon"
        case .ounce:
            return "Ounce"
        case .pound:
            return "Pound"
        case .gram:
            return "Gram"
        case .pinch:
            return "Pinch"
        case .item:
            return "Item"
        }
    }
    
    var abbreviation: String {
        switch self {
        case .teaspoon:
            return "Tsp"
        case .tablespoon:
            return "Tbsp"
        case .fluidOunce:
            return "Fl oz"
        case .cup:
            return "Cup"
        case .pint:
            return "Pt"
        case .quart:
            return "Qt"
        case .gallon:
            return "Gal"
        case .ounce:
            return "Oz"
        case .pound:
            return "lbs"
        case .gram:
            return "g"
        case .pinch:
            return "Pinch"
        case .item:
            return ""
        }
    }
    
    var isFractional: Bool {
        switch self {
        case .teaspoon, .tablespoon, .cup:
            return true
        default:
            return false
        }
    }
}
