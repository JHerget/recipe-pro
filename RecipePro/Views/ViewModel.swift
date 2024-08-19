//
//  ViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/8/24.
//

import Foundation

@MainActor
open class ViewModel: Identifiable {
    public let id = UUID()
}

extension ViewModel: Equatable {
    public nonisolated static func ==(lhs: ViewModel, rhs: ViewModel) -> Bool {
        lhs.id == rhs.id
    }
}
