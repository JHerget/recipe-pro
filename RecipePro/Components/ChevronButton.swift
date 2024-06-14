//
//  ChevronUpButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/10/24.
//

import Foundation
import SwiftUI

fileprivate enum Direction {
    case up, down, left, right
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

struct ChevronButton: View {
    fileprivate var direction: Direction
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            switch direction {
            case .up:
                Image(systemName: Constants.Icons.ChevronUp)
            case .down:
                Image(systemName: Constants.Icons.ChevronDown)
            case .left:
                Image(systemName: Constants.Icons.ChevronLeft)
            case .right:
                Image(systemName: Constants.Icons.ChevronRight)
            }
        }
    }
}
