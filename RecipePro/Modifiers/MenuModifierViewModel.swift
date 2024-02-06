//
//  MenuModifierViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/6/24.
//

import Foundation
import SwiftUI

@Observable
final class MenuModifierViewModel {
    var showingMenu = false
    
    var menuOffset: CGSize {
        if showingMenu {
            return CGSize.zero
        }
        
        return CGSize(width: -2*Constants.Layout.MenuWidth, height: 0)
    }
    
    var hideMenuTapGesture: AnyGesture<TapGesture.Value>? {
        if showingMenu {
            let gesture =  TapGesture().onEnded {
                self.hideMenu()
            }
            
            return AnyGesture(gesture)
        }
        
        return nil
    }
    
    var menuSwipeGesture: AnyGesture<DragGesture.Value> {
        let gesture = DragGesture(minimumDistance: 20)
            .onEnded { gesture in
                if gesture.translation.width > 100 {
                    self.showMenu()
                } else {
                    self.hideMenu()
                }
            }
        
        return AnyGesture(gesture)
    }
    
    func showMenu() {
        showingMenu = true
    }
    
    func hideMenu() {
        showingMenu = false
    }
}
