//
//  ChevronUpButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/10/24.
//

import Foundation
import SwiftUI

enum Direction {
    case up, down, left, right
}

struct ChevronButton: View {
    var icon: Image
    var action: () -> Void
    
    var body: some View {
        Button(action: action) { icon }
    }
}

extension ChevronButton {
    init(direction: Direction, action: @escaping () -> Void) {
        switch direction {
        case .up:
            self.init(icon: Image(systemName: .chevronUp), action: action)
        case .down:
            self.init(icon: Image(systemName: .chevronDown), action: action)
        case .left:
            self.init(icon: Image(systemName: .chevronLeft), action: action)
        case .right:
            self.init(icon: Image(systemName: .chevronRight), action: action)
        }
    }
}

struct ChevronUpButton: View {
    var action: () -> Void
    
    var body: some View {
        ChevronButton(direction: .up, action: action)
    }
}

struct ChevronDownButton: View {
    var action: () -> Void
    
    var body: some View {
        ChevronButton(direction: .down, action: action)
    }
}

struct ChevronLeftButton: View {
    var action: () -> Void
    
    var body: some View {
        ChevronButton(direction: .left, action: action)
    }
}

struct ChevronRightButton: View {
    var action: () -> Void
    
    var body: some View {
        ChevronButton(direction: .right, action: action)
    }
}
