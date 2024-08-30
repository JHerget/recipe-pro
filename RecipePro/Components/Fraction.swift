//
//  Fraction.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/24/24.
//

import SwiftUI

struct Fraction: View {
    let coefficient: Int
    let numerator: Int
    let denominator: Int
    
    var body: some View {
        HStack(spacing: 3) {
            if coefficient > 0 {
                Text("\(coefficient)")
            }
            
            if numerator > 0 {
                VStack(spacing: 2) {
                    Text("\(numerator)")
                    
                    Rectangle()
                        .frame(width: 18, height: 1.5)
                    
                    Text("\(denominator)")
                }
                .font(.system(size: 12))
                .fontWeight(.semibold)
            }
        }
    }
}

extension Fraction {
    init(_ value: Float) {
        let wholeValue = Int(value)
        let ratio = Rational(approximating: value - Float(wholeValue))
        
        if ratio.numerator == ratio.denominator {
            coefficient = wholeValue + 1
            numerator = 0
            denominator = 0
        } else {
            coefficient = wholeValue
            numerator = ratio.numerator
            denominator = ratio.denominator
        }
    }
}

#Preview {
    Fraction(3.65)
}
