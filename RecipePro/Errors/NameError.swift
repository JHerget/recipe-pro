//
//  NameError.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/25/24.
//

import Foundation

enum NameError: String {
    case empty = "A name must be provided"
    case notUnique = "Please provide a unique name"
    case none
}
