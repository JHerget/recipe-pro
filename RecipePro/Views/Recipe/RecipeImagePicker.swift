//
//  RecipeImage.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/16/24.
//

import PhotosUI
import SwiftUI

struct RecipeImagePicker: View {
    @Binding var imageData: Data?
    
    var body: some View {
        Group {
            if let data = imageData {
                if let uiImage = UIImage(data: data) {
                    VStack {
                        Image(uiImage: uiImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(maxHeight: 350)
                            .clipped()
                        
                        editButton
                    }
                }
            } else {
                defaultView
            }
        }
    }
}

extension RecipeImagePicker {
    @ViewBuilder var defaultView: some View {
        PhotosPickerWrapper(imageData: $imageData) {
            ZStack {
                Color.themePrimary
                VStack {
                    Image(systemName: .photoRectangleFilled)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                    
                    Text("Add a photo")
                }
                .padding()
                .background(.regularMaterial)
                .cornerRadius(12)
            }
        }
        .foregroundColor(.accentColor)
        .frame(height: 350)
    }
    
    @ViewBuilder var editButton: some View {
        PhotosPickerWrapper(imageData: $imageData) {
            Text("Edit")
                .fontWeight(.medium)
                .padding(5)
                .frame(width: 75)
                .background(Color.systemGray5)
                .foregroundColor(Color.systemLabel)
                .clipShape(.capsule)
        }
        .frame(maxWidth: .infinity)
    }
}
