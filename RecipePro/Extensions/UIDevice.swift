//
//  UIDevice.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/25/24.
//

import Foundation
import UIKit

extension UIDevice {
    static var isSimulator: Bool {
        #if targetEnvironment(simulator)
        true
        #else
        false
        #endif
    }
}
