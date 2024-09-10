//
//  InstructionOrder.swift
//  RecipePro
//
//  Created by Jordan Herget on 9/1/24.
//

import Foundation
import SwiftUI

@MainActor
struct InstructionOrder: View {
    @Environment(\.dismiss) private var dismiss
    
    @Binding var instructions: [EditableInstruction]
    
    var body: some View {
        List {
            ForEach(instructions) { instruction in
                HStack {
                    Text("\(instruction.orderNumber)")
                        .frame(width: 25, height: 25)
                        .background(Color.themeTertiary)
                        .foregroundColor(.themePrimary)
                        .font(.system(size: 15))
                        .bold()
                        .clipShape(Circle())
                        .frame(maxHeight: .infinity, alignment: .top)
                        .padding(.trailing, 8)
                        .padding(.top, 8)
                    
                    Text(instruction.text)
                }
            }
            .onMove(perform: reorderInstructions)
        }
        .environment(\.editMode, .constant(.active))
        .navigationTitle("Reorder Instructions")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done", action: { dismiss() })
            }
        }
    }
}

extension InstructionOrder {
    func reorderInstructions(_ source: IndexSet, _ destination: Int) {
        instructions.move(fromOffsets: source, toOffset: destination)
        instructions.setOrder()
    }
}

extension View {
    @MainActor func instructionOrder(isPresented: Binding<Bool>, instructions: Binding<[EditableInstruction]>) -> some View {
        sheet(isPresented: isPresented) {
            NavigationStack {
                InstructionOrder(instructions: instructions)
            }
        }
    }
}

#Preview {
    let container = SwiftDataManager.container
    @State var editableRecipe = EditableRecipe(for: Recipe.sampleRecipe)
    
    return NavigationStack {
        InstructionOrder(instructions: $editableRecipe.instructions)
    }
    .modelContainer(container)
}
