//
//  TagListSelect.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/19/24.
//

import SwiftData
import SwiftUI

struct TagListSelect: View {
    @Query(sort: \Tag.name) private var tags: [Tag]
    
    @Binding var selected: [Tag]
    
    var body: some View {
        TagList { tag in
            HStack {
                Button(tag.name) {
                    selectTag(tag)
                }
                
                if selected.contains(tag) {
                    Spacer()
                    Image(systemName: Constants.Icons.Checkmark)
                }
            }
        }
        .onChange(of: tags, checkSelectedExist)
    }
}

extension TagListSelect {
    func selectTag(_ tag: Tag) {
        
        
        if selected.contains(tag) {
            selected.removeAll { $0.id == tag.id }
            return
        }
        
        selected.append(tag)
    }
    
    func checkSelectedExist() {
        for tag in selected {
            if !tags.contains(tag) {
                selected.removeAll { $0.id == tag.id }
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.PreviewContainer
    
    return ModalCommonNavigation {
        TagListSelect(selected: .constant(SwiftDataManager.SampleTags))
    }
    .modelContainer(container)
}
