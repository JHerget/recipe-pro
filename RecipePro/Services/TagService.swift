//
//  TagService.swift
//  RecipePro
//
//  Created by Jordan Herget on 5/28/24.
//

import Foundation

@MainActor
final class SharedTagService: ModelService<Tag> {
    static let shared = SharedTagService()
    
    var tags: [Tag] {
        models.sorted { $0.name < $1.name }
    }

    func isUnique(name: String) -> Bool {
        return tags.filter { $0.name.localizedCaseInsensitiveCompare(name) == .orderedSame }.isEmpty
    }
}

protocol TagService {
    var service: SharedTagService { get }
}

@MainActor
extension TagService {
    var service: SharedTagService {
        SharedTagService.shared
    }
}
