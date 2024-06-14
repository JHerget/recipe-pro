//
//  FocusManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/12/24.
//

import Foundation
import SwiftUI

enum FocusId: Hashable {
    case string(String)
    case int(Int)
}

final class FocusManager<T: Hashable> {
    private var head: Input<T>?
    private var current: Input<T>?
    private var unregisteredInputs = [Input<T>]()
    
    func register(id: T) {
        guard canRegister(id: id) else { return }
        
        var input = Input(id: id)
        
        if let unregisteredInput = unregisteredInputs.first(where: { $0.id == id }) {
            input = unregisteredInput
            
            unregisteredInputs.removeAll { $0.id == id }
        }
        
        if let head = head {
            input.next = head
            head.previous = input
            self.head = input
            return
        }
        
        head = input
    }
    
    func registerChild(for parentId: T, childId: T) {
        if !canRegister(id: parentId) {
            head?.find(parentId)?.children.insert(childId, at: 0)
            return
        }
        
        if let index = unregisteredInputs.firstIndex(where: { $0.id == parentId }) {
            unregisteredInputs[index].children.insert(childId, at: 0)
            return
        }
        
        let input = Input(id: parentId)
        input.children.insert(childId, at: 0)
        
        unregisteredInputs.append(input)
    }
    
    func deregisterChild(for parentId: T, childId: T) {
        head?.find(parentId)?.children.removeAll { $0 == childId }
    }
    
    func canRegister(id: T) -> Bool {
        if let head = head {
            return head.find(id) == nil
        }
        
        return true
    }
    
    func next() -> T? {
        let currentId = current?.currentId()
        let nextId = current?.nextId()
        
        if nextId == currentId {
            current = current?.next
            return current?.currentId()
        }
        
        return nextId
    }
    
    func previous() -> T? {
        let currentId = current?.currentId()
        let previousId = current?.previousId()
        
        if previousId == currentId {
            current = current?.previous
            return current?.currentId()
        }
        
        return previousId
    }
    
    func noFocus() {
        current = nil
    }
    
    func setCurrent(id: T) {
        current?.childIndex = 0
        current = head?.find(id)
    }
    
    func reset() {
        head = nil
        current = nil
    }
}


fileprivate final class Input<T: Hashable> {
    var id: T
    var next: Input?
    var previous: Input?
    var children = [T]()
    var childIndex = 0
    
    init(id: T) {
        self.id = id
    }
    
    func find(_ id: T) -> Input? {
        if self.id == id {
            return self
        }
        
        if let next = next {
            return next.find(id)
        }
        
        return nil
    }
    
    func nextId() -> T {
        if children.count <= 0 {
            childIndex = 0
            return id
        }
        
        if childIndex >= children.count - 1 {
            childIndex = children.count - 1
            return children[childIndex]
        }
        
        childIndex += 1
        return children[childIndex]
    }
    
    func previousId() -> T {
        if children.count <= 0 {
            childIndex = 0
            return id
        }
        
        if childIndex <= 0 {
            childIndex = 0
            return children[childIndex]
        }
        
        childIndex -= 1
        return children[childIndex]
    }
    
    func currentId() -> T {
        if children.count <= 0 {
            return id
        }
        
        return children[childIndex]
    }
}

final class FocusScope {
    var focusState: FocusState<FocusId?>.Binding
    var focusManager: FocusManager<FocusId>
    var parentId: FocusId
    
    init(focusState: FocusState<FocusId?>.Binding, focusManager: FocusManager<FocusId>, parentId: FocusId) {
        self.focusState = focusState
        self.focusManager = focusManager
        self.parentId = parentId
    }
}
