//
//  Tag.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/15/24.
//

import Foundation
import SwiftData

enum TagType: String, Codable, Identifiable, CaseIterable {
    case ingredient, recipe
    
    var id: String {
        rawValue
    }
}

@Model
class Tag: Codable {
    enum CodingKeys: CodingKey {
        case name, type
    }
    
    var name: String
    var type: TagType
    
    init(_ name: String, type: TagType) {
        self.name = name
        self.type = type
    }
    
    init(type: TagType) {
        name = ""
        self.type = type
    }
    
    init() {
        name = ""
        type = .ingredient
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        type = try container.decode(TagType.self, forKey: .type)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(type, forKey: .type)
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
struct EditableTag: Identifiable {
    let original: Tag
    
    let id = UUID()
    var name: String
    var type: TagType
    
    var isNameChanged: Bool {
        name != original.name
    }
    
    init(for tag: Tag) {
        original = tag
        name = original.name
        type = original.type
    }
    
    init() {
        original = Tag()
        name = original.name
        type = original.type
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
        original.type = type
        
        insert(original)
    }
    
    func delete() {
        delete(original)
    }
}
