//
//  SettingsView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct AppSettings: View {
    @Environment(\.showMenu) private var showMenu
    @State private var viewModel: AppSettingsViewModel
    
    var body: some View {
        Text("Settings")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MenuButton(action: showMenu)
                }
        }
    }
    
    init() {
        let viewModel = AppSettingsViewModel()
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    AppSettings()
}
