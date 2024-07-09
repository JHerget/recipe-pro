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
    
    func getFloatValue() -> Float {
        Float(coefficient) + Float(numerator) / Float(denominator)
    }
    
    func setFractionInputs(from value: Float) {
        coefficient = Int(value)
        
        let ratio = Rational(approximating: value - Float(coefficient))
        numerator = ratio.numerator
        denominator = ratio.denominator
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
