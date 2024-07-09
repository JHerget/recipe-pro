//
//  AddTag.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import Foundation
import SwiftUI

@MainActor
struct TagList<Content: View>: View {
    @Bindable var vm: TagViewModel
    var sortBy: ((Tag, Tag) -> Bool)?
    @ViewBuilder var content: (_ tag: Tag) -> Content
    
    var body: some View {
        List(filteredSortedTags) { tag in
            content(tag)
                .contextMenu {
                    Button("Edit") { vm.selectTag(tag) }
                    Button("Delete", role: .destructive) { vm.deleteTag(tag) }
                }
        }
        .navigationTitle("Tags")
        .searchable(text: $vm.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Tag name")
        .overlay { contentUnavailable }
        .toolbar(content: toolbarItems)
        .tagEditor(tag: $vm.tagEditor)
    }
}

extension TagList {
    @ViewBuilder var contentUnavailable: some View {
        if vm.tags.isEmpty {
            ContentUnavailableView {
                Label("No tags", systemImage: .tagCircleFilled)
            } description: {
                Text("Add a tag to view it here")
            }
        } else if vm.filteredTags.isEmpty {
            ContentUnavailableView {
                Label("No Results", systemImage: .magnifyingGlass)
            } description: {
                Text("Check the spelling or try a new search.")
                Button("Add new tag \"\(vm.searchText)\"") {
                    hideKeyboard()
                    vm.quickAddTag(name: vm.searchText)
                }
            }
        }
    }
    
    var filteredSortedTags: [Tag] {
        if let sortBy {
            return vm.filteredTags.sorted(by: sortBy)
        }
        
        return vm.filteredTags
    }
    
    @ToolbarContentBuilder func toolbarItems() -> some ToolbarContent {
        if vm.canSort {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button(action: { vm.tagType = nil }) {
                        Text("All")
                        
                        if vm.tagType == nil {
                            Spacer()
                            Image(systemName: .checkmark)
                        }
                    }
                    
                    ForEach(TagType.allCases) { type in
                        Button(action: { vm.tagType = type }) {
                            Text(type.rawValue.capitalized(with: .current))
                            
                            if vm.tagType == type {
                                Spacer()
                                Image(systemName: .checkmark)
                            }
                        }
                    }
                } label: {
                    Label("Filter", systemImage: .lineHorizontalDecreaseCircle)
                }
            }
        }
        
        ToolbarItem(placement: .topBarTrailing) {
            Button(action: { vm.selectTag() }) {
                Image(systemName: .plus)
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        TagList(vm: TagViewModel()) { _ in }
    }
    .modelContainer(container)
}
