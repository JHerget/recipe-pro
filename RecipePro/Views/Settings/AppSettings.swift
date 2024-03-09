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
                NavigationLink(value: IngredientListDestination()) {
                    SettingsOption("All Ingredients", systemName: Constants.Icons.Ingredient, iconColor: .orange)
                }
                NavigationLink(value: TagListEditDestination()) {
                    SettingsOption("Tags", systemName: Constants.Icons.Tag, iconColor: .cyan)
                        .accessibilityIdentifier("AppSettings Tags")
                }
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    AppSettings()
}
