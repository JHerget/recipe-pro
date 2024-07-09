//
//  TagViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/19/24.
//

import Foundation

@Observable
final class TagViewModel: ViewModel, TagService {
    var tagEditor: TagEditorViewModel?
    var tagType: TagType?
    var canSort = true
    var searchText = ""
    
    var tags: [Tag] {
        if let tagType {
            return service.tags.filter { $0.type == tagType }
        }
        
        return service.tags
    }
    
    init(type: TagType? = nil) {
        if let type {
            tagType = type
            canSort = false
        }
    }
    
    var filteredTags: [Tag] {
        searchText.isEmpty ? tags : tags.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    func deleteTag(_ tag: Tag) {
        service.delete(tag)
    }
    
    func quickAddTag(name: String) {
        selectTag(Tag(name, type: tagType ?? .ingredient))
    }
    
    func selectTag(_ tag: Tag? = nil) {
        if tag == nil {
            tagEditor = TagEditorViewModel(tag: Tag(type: tagType ?? .ingredient))
            return
        }
        
        tagEditor = TagEditorViewModel(tag: tag)
    }
}
