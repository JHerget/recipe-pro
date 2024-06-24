//
//  ContentView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/14/24.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabNavigation()
    }
}

#Preview {
    let container = SwiftDataManager.previewContainer
    
    return ContentView()
        .modelContainer(container)
}
