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
    var orderNumber: Int
    
    init(text: String = "", order: Int) {
        self.text = text
        orderNumber = order
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        text = try container.decode(String.self, forKey: .text)
        orderNumber = try container.decode(Int.self, forKey: .orderNumber)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(text, forKey: .text)
        try container.encode(orderNumber, forKey: .orderNumber)
    }
}

extension Instruction: Equatable {
    static func ==(lhs: Instruction, rhs: Instruction) -> Bool {
        lhs.id == rhs.id
    }
}

@MainActor
@Observable
class EditableInstruction: Identifiable {
    let original: Instruction
    
    let id = UUID()
    var text: String
    var orderNumber: Int
    
    init(for instruction: Instruction) {
        original = instruction
        text = original.text
        orderNumber = original.orderNumber
    }
}

extension EditableInstruction: Equatable {
    nonisolated static func ==(lhs: EditableInstruction, rhs: EditableInstruction) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableInstruction: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.persistentModelID
        let results = fetch(predicate: #Predicate<Instruction> { item in
            item.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        text != original.text || orderNumber != original.orderNumber
    }
    
    func save() {
        original.text = text
        original.orderNumber = orderNumber
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}

@MainActor
protocol OrderableInstruction {
    var orderNumber: Int { get set }
}

extension EditableInstruction: OrderableInstruction {}
