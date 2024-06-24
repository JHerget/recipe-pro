//
//  TextFieldFormats.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/8/24.
//

import Foundation

struct IntegerFloatStyle: ParseableFormatStyle {
    var parseStrategy: IntegerFloatStrategy = .init()
    
    func format(_ value: Float) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(format: "%.1f", value).replacingOccurrences(of: ".0", with: "")
        } else {
            return "\(value)"
        }
    }
}

struct IntegerFloatStrategy: ParseStrategy {
    func parse(_ value: String) throws -> Float {
        let components = value.split(separator: ".", omittingEmptySubsequences: false)
        let sanitizedValue = components.prefix(2).joined(separator: ".")
        
        return Float(sanitizedValue) ?? 0
    }
}

extension FormatStyle where Self == IntegerFloatStyle {
    static var float: IntegerFloatStyle {
        IntegerFloatStyle()
    }
}
