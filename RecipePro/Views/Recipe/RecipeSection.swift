//
//  RecipeSection.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/17/24.
//

import SwiftUI

struct RecipeSection<Content: View>: View {
    @State private var isOpen = false
    @State private var editable = true
    @FocusState private var isEditing: Bool
    
    @Binding var name: String
    var delete: () -> Void
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        Group {
            VStack {
                HStack {
                    if editable {
                        Button(role: .destructive) {
                            delete()
                        } label: {
                            Image(systemName: Constants.Icons.MinusCircleFilled)
                        }
                        
                        ClearableTextField("Section Name", text: $name)
                            .frame(width: 200)
                            .focused($isEditing)
                    } else {
                        Text(name)
                            .fontWeight(.medium)
                    }
                    
                    Spacer()
                    
                    Image(systemName: Constants.Icons.ChevronRight)
                        .rotationEffect(.degrees(isOpen ? 90 : 0))
                }
                .padding(.vertical, 3)
                .padding(.horizontal)
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
            .onTapGesture {
                isEditing = false
                
                withAnimation(.snappy(duration: 0.3)) {
                    isOpen.toggle()
                }
            }
            
            if isOpen {
                content()
                    .transition(.asymmetric(insertion: .scale, removal: .opacity))
            }
            
            Divider()
        }
    }
}

extension RecipeSection {
    init(name: String, content: @escaping () -> Content) {
        _name = .constant(name)
        _editable = State(initialValue: false)
        self.delete = {}
        self.content = content
    }
}


#Preview {
    VStack {
        RecipeSection(name: "Preview Section") {
            Text("This is a RecipeSection in a preview.")
        }
        
        RecipeSection(name: .constant("Preview Section"), delete: {}) {
            Text("This is a RecipeSection in a preview.")
        }
    }
}
