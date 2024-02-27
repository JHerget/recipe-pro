//
//  TagListEdit.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/19/24.
//

import SwiftUI

struct TagListEditDestination: Destination {}

struct TagListEdit: View {
    @State private var selectedTag: Tag?
    
    var body: some View {
        TagList { tag in
            Button(tag.name) {
                selectTag(tag)
            }
        }
        .sheet(item: $selectedTag) { tag in
            ModalCommonNavigation {
                EditTag(tag: tag)
            }
            .presentationDetents([.medium, .large])
        }
    }
    
    func selectTag(_ tag: Tag) {
        selectedTag = tag
    }
}

#Preview {
    TagListEdit()
}
