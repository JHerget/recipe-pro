//
//  EditTag.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/13/24.
//

import Foundation
import SwiftData
import SwiftUI

struct EditTag: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \Tag.name) private var tags: [Tag]
    
    @State private var tagName = ""
    @State private var showingDeleteConfirmation = false
    
    @Bindable var tag: Tag
    
    var body: some View {
        VStack {
            Form {
                Section {
                    TextField("Tag Name", text: $tagName)
                        .accessibilityIdentifier("Tag Name")
                } footer: {
                    if !canSave && tagName != tag.name {
                        Text(nameErrorMessage.rawValue)
                            .foregroundStyle(.red)
                    }
                }
                
                Section {
                    HStack {
                        Spacer()
                        Button("Delete Tag", role: .destructive, action: showDeleteConfirmation)
                            .accessibilityIdentifier("Delete Tag")
                        Spacer()
                    }
                }
            }
        }
        .navigationTitle("Tag")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    saveTag(tag)
                    dismiss()
                }
                .accessibilityIdentifier("Save Tag")
                .disabled(!canSave)
            }
            
            ToolbarItem(placement: .topBarLeading) {
                Button("Cancel") { dismiss() }
                    .accessibilityIdentifier("Cancel Edit Tag")
            }
        }
        .confirmationDialog(
            "Delete Tag",
            isPresented: $showingDeleteConfirmation, presenting: tag
        ) { tag in
            Button("Cancel", role: .cancel) {}
                .accessibilityIdentifier("Cancel Delete Tag")
            Button("Delete", role: .destructive) {
                deleteTag(tag)
                dismiss()
            }
            .accessibilityIdentifier("Confirm Delete Tag")
        } message: { _ in
            Text("Are you sure you want to delete this tag?")
        }
        .onFirstAppear {
            tagName = tag.name
        }
    }
}

extension EditTag {
    var isUnique: Bool {
        tags.filter { $0.name == tagName }.isEmpty
    }
    
    var nameErrorMessage: NameError {
        guard !tagName.isEmpty else { return .empty }
        guard isUnique else { return .notUnique }
        
        return .none
    }
    
    var canSave: Bool {
        guard nameErrorMessage == .none else { return false }
        
        return true
    }
}

extension EditTag {
    func saveTag(_ tag: Tag) {
        guard canSave else { return }
        
        let isNew = tag.name.isEmpty
        tag.name = tagName.lowercased().capitalized(with: .current)
        
        if isNew {
            modelContext.insert(tag)
        }
    }
    
    func deleteTag(_ tag: Tag) {
        let tagExists = !tags.filter { $0.id == tag.id }.isEmpty
        
        guard tagExists else { return }
        
        modelContext.delete(tag)
    }
    
    func showDeleteConfirmation() {
        showingDeleteConfirmation = true
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Tag.self, configurations: config)
    
    return EditTag(tag: Tag())
        .modelContainer(container)
}
