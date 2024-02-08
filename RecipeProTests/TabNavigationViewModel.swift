//
//  NavigationManagerTests.swift
//  RecipeProTests
//
//  Created by Jordan Herget on 2/6/24.
//

import XCTest
@testable import RecipePro

final class TabNavigationViewModelTests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = true
    }
    
    func test_TabNavigationViewModel_Path_PopsToRoot() throws {
        let viewModel = TabNavigationViewModel()
        
        viewModel.selection = .recipeList
        viewModel[.recipeList].append(Recipe())
        XCTAssertEqual(viewModel[.recipeList].count, 1)
        
        viewModel.popToRoot()
        XCTAssertEqual(viewModel[.recipeList].count, 0)
    }
    
    func test_TabNavigationViewModel_Path_SamePathPopsToRoot() throws {
        let viewModel = TabNavigationViewModel()
        
        viewModel.selection = .recipeList
        viewModel[.recipeList].append(Recipe())
        XCTAssertEqual(viewModel[.recipeList].count, 1)
        
        viewModel.selection = .recipeList
        XCTAssertEqual(viewModel[.recipeList].count, 0)
    }
}
