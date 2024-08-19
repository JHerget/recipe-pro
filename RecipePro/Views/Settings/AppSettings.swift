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
                NavigationLink(value: TagListEditDestination()) {
                    SettingsOption("Tags", systemName: .tag, iconColor: .cyan)
                }
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    AppSettings()
}
