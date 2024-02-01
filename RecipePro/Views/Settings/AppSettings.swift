//
//  SettingsView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct AppSettings: View {
    @Environment(\.menuManager) private var menuManager
    @State private var viewModel: AppSettingsViewModel
    
    var body: some View {
        NavigationStack {
            Text("Settings")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        MenuButton(action: menuManager.showMenu)
                    }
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
