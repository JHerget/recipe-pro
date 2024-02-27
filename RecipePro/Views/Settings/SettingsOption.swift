//
//  SettingsItem.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/19/24.
//

import SwiftUI

struct SettingsOption: View {
    let label: String
    let systemName: String
    let iconColor: Color
    
    var body: some View {
        HStack {
            Image(systemName: systemName)
                .frame(width: 24, height: 24)
                .background(iconColor)
                .clipShape(RoundedRectangle(cornerRadius: 5))
                .foregroundColor(.white)
            
            Text(label)
        }
    }
}

extension SettingsOption {
    init(_ label: String, systemName: String, iconColor: Color) {
        self.label = label
        self.systemName = systemName
        self.iconColor = iconColor
    }
}
