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
    var searchText = ""
    
    var tags: [Tag] {
        service.tags
    }
    
    var filteredTags: [Tag] {
        searchText.isEmpty ? tags : tags.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    func deleteTag(_ tag: Tag) {
        service.delete(tag)
    }
    
    func quickAddTag(name: String) {
        selectTag(Tag(name))
    }
    
    func selectTag(_ tag: Tag? = nil) {
        if tag == nil {
            tagEditor = TagEditorViewModel(tag: Tag())
            return
        }
        
        tagEditor = TagEditorViewModel(tag: tag)
    }
}
