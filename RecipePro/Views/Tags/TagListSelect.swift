//
//  TagListSelect.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/19/24.
//

import Foundation
import SwiftData
import SwiftUI

@MainActor
struct TagListSelect: View {
    @Bindable var vm = TagViewModel()
    @Binding var selected: [Tag]
    
    var body: some View {
        TagList(vm: vm, sortBy: sortBySelectedFirst) { tag in
            HStack {
                Button(tag.name) { selectTag(tag) }
                
                if selected.contains(tag) {
                    Spacer()
                    Image(systemName: .checkmark)
                }
            }
        }
        .onChange(of: vm.tags, checkSelectedExist)
    }
}

extension TagListSelect {
    func selectTag(_ tag: Tag) {
        withAnimation {
            if selected.contains(tag) {
                selected.removeAll { $0.id == tag.id }
                return
            }
            
            selected.append(tag)
        }
    }
    
    func checkSelectedExist() {
        for tag in selected {
            if !vm.tags.contains(tag) {
                selected.removeAll { $0.id == tag.id }
            }
        }
    }
    
    func sortBySelectedFirst(_ lhs: Tag, _ rhs: Tag) -> Bool {
        let containsLhs = selected.contains(lhs)
        let containsRhs = selected.contains(rhs)
        
        if !containsLhs || !containsRhs {
            if containsLhs { return true }
            if containsRhs { return false }
        }
        
        return lhs < rhs
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    let tag = Tag("Produce", type: .ingredient)
    
    return NavigationStack {
        TagListSelect(selected: .constant([tag]))
    }
    .modelContainer(container)
}
