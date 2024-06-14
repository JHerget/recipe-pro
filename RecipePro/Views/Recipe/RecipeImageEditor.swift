//
//  RecipeImage.swift
//  RecipePro
//
//  Created by Jordan Herget on 3/16/24.
//

import PhotosUI
import SwiftUI

struct RecipeImageEditor: View {
    @Binding var imageData: Data?
    
    var body: some View {
        Group {
            if let data = imageData {
                if let uiImage = UIImage(data: data) {
                    VStack {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                        
                        HStack {
                            Spacer()
                            PhotosPickerWrapper(imageData: $imageData) {
                                Text("Edit")
                                    .fontWeight(.medium)
                                    .padding(5)
                                    .frame(width: 75)
                                    .background(Color(UIColor.secondarySystemFill))
                                    .foregroundColor(.black)
                                    .clipShape(.capsule)
                            }
                            Spacer()
                        }
                    }
                }
            } else {
                PhotosPickerWrapper(imageData: $imageData) {
                    ZStack {
                        Color.gray
                        Image(systemName: Constants.Icons.PhotoRectangleFilled)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.white)
                    }
                }
                .frame(height: 300)
            }
        }
    }
}
