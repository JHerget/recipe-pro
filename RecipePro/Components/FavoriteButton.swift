//
//  FavoriteButton.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/14/24.
//

import SwiftUI

struct FavoriteButton: View {
    @Binding var isFavorite: Bool
    
    var body: some View {
        Button(action: { isFavorite.toggle() }) {
            Image(systemName: isFavorite ? .heartFilled : .heart)
        }
        .foregroundColor(.pink)
        .symbolEffect(.bounce, value: isFavorite)
    }
}

struct FavoriteIcon: View {
    var body: some View {
        FavoriteButton(isFavorite: .constant(true))
    }
}
