//
//  RecipeSection.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/17/24.
//

import SwiftUI

struct CollapsibleBox<Content: View>: View {
    @State private var isOpen = false
    
    var name: String
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack {
            HStack {
                Text(name)
                    .fontWeight(.medium)
                
                Spacer()
                
                Image(systemName: .chevronRight)
                    .rotationEffect(.degrees(isOpen ? 90 : 0))
            }
            .padding(25)
            .contentShape(Rectangle())
            .onTapGesture {
                withAnimation(.snappy(duration: 0.3)) {
                    isOpen.toggle()
                }
            }
            
            if isOpen {
                content()
                    .transition(.asymmetric(insertion: .scale, removal: .opacity))
                    .frame(maxWidth: .infinity)
                    .padding(.bottom)
            }
        }
        .background(Color.systemBackground)
    }
}

#Preview {
    VStack {
        CollapsibleBox(name: "Preview Section") {
            List(0..<6) { _ in
                Text("This is a CollapsibleBox in a preview.")
            }
            .frame(height: 300)
            .listStyle(.plain)
        }
    }
    .padding()
    .background(Color.systemGroupedBackground)
}
