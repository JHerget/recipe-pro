//
//  TagEditorViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/9/24.
//

import Foundation

@Observable
final class TagEditorViewModel: EditorViewModel, TagService {
    var editTag = EditableTag()
    
    override var canDelete: Bool {
        !editTag.isNew
    }
    
    override var canSave: Bool {
        isUnique && !editTag.name.isEmpty
    }
    
    override var hasChanges: Bool {
        editTag.hasUnsavedChanges
    }
    
    var isUnique: Bool {
        service.isUnique(name: editTag.name.trimmingCharacters(in: .whitespaces)) || !editTag.isNameChanged
    }
    
    var isEmptyAndChanged: Bool {
        editTag.name.isEmpty && editTag.isNameChanged
    }
    
    init(tag: Tag? = nil) {
        if let tag {
            editTag = EditableTag(for: tag)
        }
    }
    
    override func delete() {
        editTag.delete()
    }
    
    override func save() {
        guard canSave else { return }
        editTag.save()
    }
}
