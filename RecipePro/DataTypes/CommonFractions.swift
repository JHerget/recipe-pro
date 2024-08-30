//
//  CommonFractions.swift
//  RecipePro
//
//  Created by Jordan Herget on 8/29/24.
//

import Foundation

enum CommonFractions: String, CaseIterable, Identifiable, Hashable {
    case half, third, twoThirds, fourth, threeFourths, eighth, threeEighths, fiveEighths, sevenEighths
    
    var id: String {
        rawValue
    }
    
    var value: Float {
        switch self {
        case .half:
            return 0.5
        case .third:
            return 0.333
        case .twoThirds:
            return 0.666
        case .fourth:
            return 0.25
        case .threeFourths:
            return 0.75
        case .eighth:
            return 0.125
        case .threeEighths:
            return 0.375
        case .fiveEighths:
            return 0.625
        case .sevenEighths:
            return 0.875
        }
    }
    
    var text: String {
        switch self {
        case .half:
            return "½"
        case .third:
            return "⅓"
        case .twoThirds:
            return "⅔"
        case .fourth:
            return "¼"
        case .threeFourths:
            return "¾"
        case .eighth:
            return "⅛"
        case .threeEighths:
            return "⅜"
        case .fiveEighths:
            return "⅝"
        case .sevenEighths:
            return "⅞"
        }
    }
}
