//
//  TagListEdit.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/19/24.
//

import SwiftUI

struct TagListEditDestination: Destination {
    var type: TagType? = nil
}

struct TagListEdit: View {
    @Bindable var vm: TagViewModel
    
    var body: some View {
        TagList(vm: vm) { tag in
            Button(tag.name) { vm.selectTag(tag) }
        }
        .tagEditor(tag: $vm.tagEditor)
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        TagListEdit(vm: TagViewModel())
    }
    .modelContainer(container)
}
