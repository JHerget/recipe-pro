//
//  ShapeStyle-CustomColors.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/20/24.
//

import Foundation
import SwiftUI

extension ShapeStyle where Self == Color {
    static var primaryColor: Color {
        Constants.Colors.PrimaryColor
    }
    
    static var secondaryColor: Color {
        Constants.Colors.SecondaryColor
    }
}

extension Color {
    static var primaryColor: Color {
        Constants.Colors.PrimaryColor
    }
    
    static var secondaryColor: Color {
        Constants.Colors.SecondaryColor
    }
}
