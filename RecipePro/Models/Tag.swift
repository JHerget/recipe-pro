//
//  Tag.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData

@Model
class Tag: Codable {
    enum CodingKeys: CodingKey {
        case name
    }
    
    var name: String
    
    init(_ name: String) {
        self.name = name
    }
    
    init() {
        name = ""
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
    }
}

extension Tag: Equatable, Comparable {
    static func ==(lhs: Tag, rhs: Tag) -> Bool {
        lhs.id == rhs.id
    }
    
    static func <(lhs: Tag, rhs: Tag) -> Bool {
        lhs.name < rhs.name
    }
}

@MainActor
@Observable
class EditableTag: Identifiable {
    let original: Tag
    
    let id = UUID()
    var name: String
    
    var isNameChanged: Bool {
        name != original.name
    }
    
    init(for tag: Tag) {
        original = tag
        name = original.name
    }
    
    init() {
        original = Tag()
        name = original.name
    }
}

extension EditableTag: Equatable {
    nonisolated static func ==(lhs: EditableTag, rhs: EditableTag) -> Bool {
        lhs.id == rhs.id
    }
}

extension EditableTag: TempModel, SwiftDataManaging {
    var isNew: Bool {
        let id = original.persistentModelID
        let results = fetch(predicate: #Predicate<Tag> { tag in
            tag.persistentModelID == id
        })
        
        return results.isEmpty // no results means it hasn't been inserted yet
    }
    
    var hasUnsavedChanges: Bool {
        isNameChanged
    }
    
    func save() {
        original.name = name.trimmingCharacters(in: .whitespaces).lowercased().capitalized(with: .current)
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
