//
//  EditorViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/8/24.
//

import Foundation

@Observable
open class EditorViewModel: ViewModel {
    var showingDeleteConfirmation = false
    var showingDiscardConfirmation = false
    
    open var canDelete: Bool { false }
    open var canSave: Bool { true }
    open var hasChanges: Bool { false }
    
    open func delete() {}
    open func save() {}
    
    func showDeleteConfirmation() {
        showingDeleteConfirmation = true
    }
    
    func showDiscardConfirmation() {
        showingDiscardConfirmation = true
    }
}
