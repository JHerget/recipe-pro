//
//  Instruction.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/18/24.
//

import Foundation
import SwiftData

@Model
class Instruction: Codable {
    enum CodingKeys: CodingKey {
        case text, orderNumber
    }
    
    var text: String
    var orderNumber: Int = 0
    
    init(text: String = "") {
        self.text = text
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        text = try container.decode(String.self, forKey: .text)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(text, forKey: .text)
    }
}

extension Instruction: Equatable {
    static func ==(lhs: Instruction, rhs: Instruction) -> Bool {
        lhs.id == rhs.id
    }
}

@MainActor
struct EditableInstruction: Identifiable {
    let original: Instruction
    
    let id = UUID()
    var text: String
    
    init(for instruction: Instruction) {
        original = instruction
        text = original.text
    }
}

extension EditableInstruction: Equatable {
    nonisolated static func ==(lhs: EditableInstruction, rhs: EditableInstruction) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableInstruction: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.id
        let results = fetch(predicate: #Predicate<Instruction> { item in
            item.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        text != original.text
    }
    
    func save() {
        original.text = text
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
