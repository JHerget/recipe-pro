//
//  ContentView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/14/24.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    var body: some View {
        ZStack {
            MenuView()
                .accessibilityIdentifier("ContentView MenuView")
            
            NavigationStack {
                TabView {
                    RecipeListView()
                        .tabItem {
                            Label("Recipes", systemImage: "book.pages")
                        }
                    
                    CalendarView()
                        .tabItem {
                            Label("Calendar", systemImage: "calendar")
                        }
                    
                    ShoppingListView()
                        .tabItem {
                            Label("Shopping List", systemImage: "list.bullet.rectangle.portrait")
                        }
                    
                    FindRecipesView()
                        .tabItem {
                            Label("Find Recipes", systemImage: "doc.text.magnifyingglass")
                        }
                    
                    SettingsView()
                        .tabItem {
                            Label("Settings", systemImage: "gearshape")
                        }
                }
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        menuButton
                    }
                }
                .gesture(viewModel.hideMenuTapGesture)
                .gesture(viewModel.menuSwipeGesture)
            }
            .transition(.move(edge: .leading))
            .offset(viewModel.menuOffset)
        }
    }
    
    var menuButton: some View {
        Image(systemName: "line.3.horizontal")
            .accessibilityIdentifier("ContentView Menu Button")
            .padding()
            .onTapGesture {
                viewModel.showMenu()
            }
    }
}

#Preview {
    ContentView()
}
