//
//  PhotosPickerWrapper.swift
//  RecipePro
//
//  Created by Jordan Herget on 4/8/24.
//

import PhotosUI
import SwiftUI

struct PhotosPickerWrapper<Content: View>: View {
    @State private var selection: PhotosPickerItem?
    
    @Binding var imageData: Data?
    @ViewBuilder let content: () -> Content
    
    var body: some View {
        PhotosPicker(selection: $selection, matching: .images) {
            content()
        }
        .task(id: selection) {
            if let selection = selection {
                selection.loadTransferable(type: Data.self) { result in
                    switch result {
                    case .success(let data):
                        imageData = data
                    case .failure(_):
                        imageData = nil
                    }
                }
            }
        }
    }
}
