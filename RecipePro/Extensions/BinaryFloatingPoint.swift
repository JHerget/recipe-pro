//
//  Float.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/25/24.
//

import Foundation

extension BinaryFloatingPoint {
    func formattedString(withPrecision precision: Int = 3) -> String {
        let formattedString = String(format: "%.\(precision)f", Double(self))
        let trimmedString = formattedString.replacingOccurrences(of: #"\.?0*$"#, with: "", options: .regularExpression)
        return trimmedString
    }
}
