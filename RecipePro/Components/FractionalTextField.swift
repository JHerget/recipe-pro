//
//  FractionalTextField.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/13/24.
//

import SwiftUI

@Observable
final class FractionalTextFieldViewModel {
    var coefficient = 0
    var numerator = 0
    var denominator = 0
    var standardWidth = 35.0
    let precision = 1000
    
    func getFloatValue() -> Float {
        let value = Float(coefficient) + Float(numerator) / Float(denominator)
        return Float(round(value * Float(precision)) / Float(precision))
    }
    
    func setFractionInputs(from value: Float) {
        let wholeNumber = Int(value)
        let decimal = value - Float(wholeNumber)
        let numerator = Int(decimal * Float(precision))
        let commonDivisor = gcd(numerator, precision)
        
        coefficient = wholeNumber
        self.numerator = numerator / commonDivisor
        denominator = precision / commonDivisor
    }
    
    func gcd(_ a: Int, _ b: Int) -> Int {
        var a = a
        var b = b
        
        while b != 0 {
            let t = b
            b = a % b
            a = t
        }
        
        return a
    }
}

struct FractionalTextField: View {
    @State private var vm = FractionalTextFieldViewModel()
    
    @Binding var value: Float
    
    var body: some View {
        HStack {
            TextField("4", value: $vm.coefficient, format: .number)
                .frame(width: vm.standardWidth)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
            
            VStack {
                TextField("1", value: $vm.numerator, format: .number)
                    .frame(width: vm.standardWidth)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .multilineTextAlignment(.center)
                    .keyboardType(.numberPad)
                
                Rectangle()
                    .frame(width: vm.standardWidth, height: 2)
                
                TextField("3", value: $vm.denominator, format: .number)
                    .frame(width: vm.standardWidth)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .multilineTextAlignment(.center)
                    .keyboardType(.numberPad)
            }
        }
        .onAppear {
            vm.setFractionInputs(from: value)
        }
        .onDisappear {
            value = vm.getFloatValue()
        }
    }
}

#Preview {
    FractionalTextField(value: .constant(5.375))
}
