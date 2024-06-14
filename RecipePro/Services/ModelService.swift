//
//  ModelService.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/29/24.
//

import Foundation
import SwiftData

@Observable
@MainActor
open class ModelService<T: PersistentModel>: SwiftDataManaging {
    var models = [T]()
    
    init() {
        fetchModels()
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(contextDidSave(_:)),
            name: .NSManagedObjectContextDidSave,
            object: nil
        )
    }
    
    @objc func contextDidSave(_ notification: Notification) {
        fetchModels()
    }
    
    func fetchModels() {
        models = fetch()
    }
}
