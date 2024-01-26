//
//  ContentViewModel.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/25/24.
//

import Foundation
import SwiftUI
import Observation

extension ContentView {
    @Observable
    class ViewModel {
        var showingMenu = false
        
        var menuOffset: CGSize {
            if showingMenu {
                return CGSize(width: Constants.Layout.MenuOffset, height: 0)
            }
            
            return CGSize.zero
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
            withAnimation {
                showingMenu = true
            }
        }
        
        func hideMenu() {
            withAnimation {
                showingMenu = false
            }
        }
    }
}
