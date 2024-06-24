//
//  NavigationBarBackButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/17/24.
//

import Foundation
import SwiftUI

enum BackgroundVisibility {
    case hidden, visible
}

struct NavigationBarBackButton: ViewModifier {
    @Environment(\.dismiss) private var dismiss
    
    var background: BackgroundVisibility
    
    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    switch background {
                    case .hidden:
                        backButton
                    case .visible:
                        backButton
                            .buttonStyle(.capsuleMaterial)
                    }
                }
            }
            .gesture(DragGesture(minimumDistance: 50, coordinateSpace: .global).onEnded { gesture in
                if gesture.startLocation.x <= 10 {
                    dismiss()
                }
            })
    }
}

extension NavigationBarBackButton {
    @ViewBuilder var backButton: some View {
        Button(action: { dismiss() }) {
            HStack {
                Image(systemName: .chevronLeft)
                Text("Back")
            }
            .bold()
        }
    }
}

extension View {
    func navigationBarBackButton(background: BackgroundVisibility = .hidden) -> some View {
        modifier(NavigationBarBackButton(background: background))
    }
}
