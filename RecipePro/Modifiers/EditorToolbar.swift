//
//  EditorToolbar.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/8/24.
//

import Foundation
import SwiftUI

struct EditorToolbar: ViewModifier {
    @Environment(\.dismiss) private var dismiss
    
    @Bindable var model: EditorViewModel
    let save: LocalizedStringKey
    let delete: LocalizedStringKey
    
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", role: .cancel) {
                        if model.hasChanges {
                            model.showDiscardConfirmation()
                        } else {
                            dismiss()
                        }
                    }
                    .confirmationDialog(
                        "Discard changes? This action can't be undone.",
                        isPresented: $model.showingDiscardConfirmation,
                        titleVisibility: .visible
                    ) {
                        Button("Discard Changes", role: .destructive) { dismiss() }
                    }
                }
                
                ToolbarItemGroup(placement: .topBarTrailing) {
                    if model.canDelete {
                        Button(action: { model.showDeleteConfirmation() }) {
                            Image(systemName: .trash)
                                .foregroundColor(.themeRed)
                                .font(.footnote)
                        }
                        .confirmationDialog(
                            "Are you sure you want to delete this?",
                            isPresented: $model.showingDeleteConfirmation,
                            titleVisibility: .visible
                        ) {
                            Button("Delete", role: .destructive) {
                                model.delete()
                                dismiss()
                            }
                        }
                    }
                    
                    Button("Save") {
                        model.save()
                        dismiss()
                    }
                    .disabled(!model.canSave)
                }
            }
            .scrollDismissesKeyboard(.interactively)
            .interactiveDismissDisabled(model.hasChanges)
            .navigationBarTitleDisplayMode(.inline)
    }
}

extension View {
    func editorToolbar(model: EditorViewModel, save: LocalizedStringKey = "Save", delete: LocalizedStringKey = "Delete") -> some View {
        modifier(EditorToolbar(model: model, save: save, delete: delete))
    }
}
