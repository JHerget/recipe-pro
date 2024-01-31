//
//  MenuService.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/30/24.
//

import Foundation
import SwiftUI

protocol MenuManagerProtocol {
    var showingMenu: Bool { get set }
    var menuOffset: CGSize { get }
    var hideMenuTapGesture: AnyGesture<TapGesture.Value>? { get }
    var menuSwipeGesture: AnyGesture<DragGesture.Value> { get }
    var showMenuShading: Color { get }
    
    func showMenu()
    func hideMenu()
}

@Observable
class MenuManager: MenuManagerProtocol {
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
