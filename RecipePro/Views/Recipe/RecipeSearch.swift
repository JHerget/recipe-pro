//
//  RecipeSearch.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/12/24.
//

import Foundation
import SwiftUI

struct RecipeSearch: View {
    @Environment(\.isSearching) private var isSearching: Bool
    
    var body: some View {
        if isSearching {
            Text("Hello")
                .background(Color.systemBackground.ignoresSafeArea(.all))
        }
    }
}
