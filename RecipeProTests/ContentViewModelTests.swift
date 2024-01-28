//
//  ContentViewModelTests.swift
//  RecipeProTests
//
//  Created by Jordan Herget on 1/27/24.
//

import XCTest
@testable import RecipePro

final class ContentViewModelTests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = true
    }
    
    func test_ContentViewModel_MenuOffset_HasValueOfConstantMenuOffset() throws {
        let viewModel = ContentView.ViewModel()
        let expected = CGSize(width: Constants.Layout.MenuOffset, height: 0)
        
        viewModel.showingMenu = true
        
        XCTAssertEqual(viewModel.menuOffset, expected)
    }
    
    func test_ContentViewModel_MenuOffset_HasValueOfZero() throws {
        let viewModel = ContentView.ViewModel()
        
        viewModel.showingMenu = false
        
        XCTAssertEqual(viewModel.menuOffset, CGSize.zero)
    }
    
    func test_ContentViewModel_HideMenuTapGesture_HasValueOfTapGesture() throws {
        let viewModel = ContentView.ViewModel()
        
        viewModel.showingMenu = true
        
        XCTAssertNotNil(viewModel.hideMenuTapGesture)
    }
    
    func test_ContentViewModel_HideMenuTapGesture_HasValueOfNil() throws {
        let viewModel = ContentView.ViewModel()
        
        viewModel.showingMenu = false
        
        XCTAssertNil(viewModel.hideMenuTapGesture)
    }
    
    func test_ContentViewModel_ShowMenu_SetsShowingMenuToTrue() throws {
        let viewModel = ContentView.ViewModel()
        
        viewModel.showingMenu = false
        viewModel.showMenu()
        
        XCTAssertTrue(viewModel.showingMenu)
    }
    
    func test_ContentViewModel_HideMenu_SetsShowingMenuToFalse() throws {
        let viewModel = ContentView.ViewModel()
        
        viewModel.showingMenu = true
        viewModel.hideMenu()
        
        XCTAssertFalse(viewModel.showingMenu)
    }
}
