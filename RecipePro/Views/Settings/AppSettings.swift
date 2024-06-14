//
//  SettingsView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct AppSettings: View {
    var body: some View {
        List {
            Section("Ingredients") {
                NavigationLink(value: IngredientListEditDestination()) {
                    SettingsOption("All Ingredients", systemName: Constants.Icons.Ingredient, iconColor: .orange)
                }
                NavigationLink(value: TagListEditDestination()) {
                    SettingsOption("Tags", systemName: Constants.Icons.Tag, iconColor: .cyan)
                }
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    AppSettings()
}
