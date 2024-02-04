//
//  EnvironmentValues-MenuManager.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import Foundation
import SwiftUI

@Observable
class MenuManager {
    var showingMenu = false
    var pathAppend: ((any Hashable) -> Void)?
    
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
    
    var showMenuShading: Color {
        if showingMenu {
            return .gray
        }
        
        return .white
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

struct MenuManagerKey: EnvironmentKey {
    static var defaultValue = MenuManager()
}

extension EnvironmentValues {
    var menuManager: MenuManager {
        get { self[MenuManagerKey.self] }
        set { self[MenuManagerKey.self] = newValue }
    }
}

