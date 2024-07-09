//
//  Array.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/11/24.
//

import Foundation
import SwiftData

extension Array where Element: Equatable & Comparable {
    func sortCommonValuesFirst(_ values: [Element]) -> [Element] {
        self.sorted { lhs, rhs in
            let containsLhs = values.contains(lhs)
            let containsRhs = values.contains(rhs)
            
            if !containsLhs || !containsRhs {
                if containsLhs { return true }
                if containsRhs { return false }
            }
            
            return lhs < rhs
        }
    }
}

extension Array where Element: PersistentModel {
    @MainActor func delete() {
        self.forEach { model in
            SwiftDataManager.context.delete(model)
            try! SwiftDataManager.context.save()
        }
    }
}

extension Array where Element: Instruction {
    @MainActor func setOrder() {
        for index in 0..<self.count {
            self[index].orderNumber = index + 1
        }
    }
    
    mutating func sort() {
        self.sort { $0.orderNumber < $1.orderNumber }
    }
    
    func sorted() -> [Instruction] {
        self.sorted { $0.orderNumber < $1.orderNumber }
    }
}

@MainActor
extension Array where Element: OrderableInstruction {
    mutating func setOrder() {
        for index in 0..<self.count {
            self[index].orderNumber = index + 1
        }
    }
    
    mutating func sort() {
        self.sort { $0.orderNumber < $1.orderNumber }
    }
    
    func sorted() -> [OrderableInstruction] {
        self.sorted { $0.orderNumber < $1.orderNumber }
    }
}

extension Array where Element: IngredientItem {
    func sorted() -> [IngredientItem] {
        self.sorted { $0.name < $1.name }
    }
}
