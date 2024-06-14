//
//  Array.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/11/24.
//

import Foundation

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
