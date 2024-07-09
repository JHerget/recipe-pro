//
//  EditTag.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/13/24.
//

import Foundation
import SwiftUI

@MainActor
struct TagEditor: View {
    @Bindable var vm: TagEditorViewModel
    
    var body: some View {
        VStack {
            Form {
                Section("Tag Name") {
                    TextField("Tag Name", text: $vm.editTag.name)
                        .validate(message: NameError.empty.description, condition: vm.isEmptyAndChanged)
                        .validate(message: NameError.notUnique.description, condition: !vm.isUnique)
                }
                
                Section("Tag Type") {
                    Picker("Type", selection: $vm.editTag.type) {
                        ForEach(TagType.allCases, id: \.self) { type in
                            Text(type.rawValue.capitalized(with: .current))
                        }
                    }
                    .segmentAccented()
                }
            }
        }
        .navigationTitle("Tag")
        .navigationBarTitleDisplayMode(.inline)
        .editorToolbar(model: vm)
    }
}

extension View {
    @MainActor func tagEditor(tag: Binding<TagEditorViewModel?>) -> some View {
        sheet(item: tag) { vm in
            NavigationStack {
                TagEditor(vm: vm)
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return NavigationStack {
        TagEditor(vm: TagEditorViewModel())
    }
    .modelContainer(container)
}
