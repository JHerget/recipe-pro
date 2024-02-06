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
            .accentColor(.primaryColor)
            .insertMenu()
    }
}

#Preview {
    ContentView()
}
