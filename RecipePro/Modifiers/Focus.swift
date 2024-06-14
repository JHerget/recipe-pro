//
//  Focus.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/12/24.
//

import Foundation
import SwiftUI

struct Focus<T: Hashable>: ViewModifier {
    var focusState: FocusState<T?>.Binding
    var focusManager: FocusManager<T>
    var id: T
    
    func body(content: Content) -> some View {
        content
            .focused(focusState, equals: id)
            .onAppear {
                focusManager.register(id: id)
            }
            .onTapGesture {
                focusManager.setCurrent(id: id)
            }
    }
}

struct FocusChild: ViewModifier {
    var focusScope: FocusScope
    var id: FocusId
    
    func body(content: Content) -> some View {
        content
            .focused(focusScope.focusState, equals: id)
            .onAppear {
                focusScope.focusManager.registerChild(for: focusScope.parentId, childId: id)
            }
            .onDisappear {
                focusScope.focusManager.deregisterChild(for: focusScope.parentId, childId: id)
            }
            .onTapGesture {
                focusScope.focusManager.setCurrent(id: focusScope.parentId)
            }
    }
}

extension View {
    func focus<T: Hashable>(_ focusState: FocusState<T?>.Binding, _ focusManager: FocusManager<T>, id: T) -> some View {
        modifier(Focus(focusState: focusState, focusManager: focusManager, id: id))
    }
    
    func focus(_ focusScope: FocusScope, id: FocusId) -> some View {
        modifier(FocusChild(focusScope: focusScope, id: id))
    }
}
