//
//  AddTag.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/10/24.
//

import SwiftData
import SwiftUI

struct TagList<Content: View>: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Tag.name) private var tags: [Tag]
    
    @State private var searchText = ""
    @State private var selectedTag: Tag?
    
    @ViewBuilder var content: (_ tag: Tag) -> Content
    
    var body: some View {
        List(filteredTags) { tag in
            content(tag)
                .contextMenu {
                    Button("Edit") { selectTag(tag) }
                    Button("Delete", role: .destructive) { deleteTag(tag) }
                }
        }
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Tag name")
        .navigationTitle("Ingredient Tags")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: addTag){
                    Image(systemName: Constants.Icons.Add)
                }
                .accessibilityIdentifier("Add Tag")
            }
        }
        .sheet(item: $selectedTag) { tag in
            ModalCommonNavigation {
                EditTag(tag: tag)
            }
            .presentationDetents([.medium, .large])
        }
    }
}

extension TagList {
    var filteredTags: [Tag] {
        searchText.isEmpty ? tags : tags.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    func addTag() { selectedTag = Tag() }
    func selectTag(_ tag: Tag) { selectedTag = tag }
    func deleteTag(_ tag: Tag) { modelContext.delete(tag) }
}
