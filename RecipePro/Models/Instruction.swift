//
//  Instruction.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData

@Model
class Instruction: Identifiable {
    let id: UUID
    var text: String
    
    init(id: UUID, text: String) {
        self.id = id
        self.text = text
    }
}
