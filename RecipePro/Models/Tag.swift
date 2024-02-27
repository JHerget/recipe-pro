//
//  Tag.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData

@Model
class Tag: Identifiable {
    let id: UUID
    var name: String
    
    init(_ name: String) {
        self.id = UUID()
        self.name = name
    }
    
    init() {
        self.id = UUID()
        self.name = ""
    }
}
