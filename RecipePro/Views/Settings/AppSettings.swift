//
//  SettingsView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct AppSettings: View {
    @State private var viewModel = AppSettingsViewModel()
    
    var body: some View {
        Text("Settings")
    }
}

#Preview {
    AppSettings()
}
