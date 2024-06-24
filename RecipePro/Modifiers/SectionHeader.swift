//
//  SectionLabel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/20/24.
//

import Foundation
import SwiftUI

struct SectionHeader<Header: View>: ViewModifier {
    @ViewBuilder var header: () -> Header
    
    func body(content: Content) -> some View {
        VStack(spacing: 4) {
            header()
                .textCase(.uppercase)
                .font(.footnote)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            content
        }
        .padding()
    }
}

extension View {
    func sectionLabel(_ label: LocalizedStringKey) -> some View {
        modifier(SectionHeader { Text(label) })
    }
    
    func sectionHeader<Content: View>(@ViewBuilder _ content: @escaping () -> Content) -> some View {
        modifier(SectionHeader(header: content))
    }
}
