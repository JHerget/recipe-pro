//
//  NameError.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/25/24.
//

import Foundation

enum NameError: Error {
    case empty
    case notUnique
    
    var description: String {
        switch(self) {
        case .empty:
            return "A name must be provided."
        case .notUnique:
            return "This name must be unique."
        }
    }
}
