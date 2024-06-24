//
//  Constants.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/26/24.
//

import Foundation
import SwiftUI

enum UnitOfMeasure: String, CaseIterable, Identifiable, Codable {
    case teaspoon
    case tablespoon
    case fluidOunce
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
    
    var text: String {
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
        case .none:
            return ""
        }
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
