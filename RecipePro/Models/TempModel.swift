//
//  TempModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/8/24.
//

import Foundation
import SwiftData

@MainActor
protocol TempModel {
    var isNew: Bool { get }
    var hasUnsavedChanges: Bool { get }
    
    func save()
    func delete()
}
