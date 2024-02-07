//
//  NavigationManagerTests.swift
//  RecipeProTests
//
//  Created by Jordan Herget on 2/6/24.
//

import XCTest
@testable import RecipePro

final class NavigationManagerTests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = true
    }
    
    func test_NavigationManager_Path_AppendValue() throws {
        let navigationManager = NavigationManager()
        
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 0)
        
        navigationManager.append(Recipe())
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 1)
    }
    
    func test_NavigationManager_Path_ReplaceValue() throws {
        let navigationManager = NavigationManager()
        let recipe1 = Recipe()
        let recipe2 = Recipe()
        
        navigationManager.append(recipe1)
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 1)
        
        navigationManager.replace(recipe2)
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 1)
    }
    
    func test_NavigationManager_Path_RemoveLastValue() throws {
        let navigationManager = NavigationManager()
        let recipe1 = Recipe()
        let recipe2 = Recipe()
        
        navigationManager.append(recipe1)
        navigationManager.append(recipe2)
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 2)
        
        navigationManager.removeLast(2)
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 0)
    }
    
    func test_NavigationManager_Path_PopToRoot() throws {
        let navigationManager = NavigationManager()
        let recipe1 = Recipe()
        let recipe2 = Recipe()
        
        navigationManager.append(recipe1)
        navigationManager.append(recipe2)
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 2)
        
        navigationManager.popToRoot()
        XCTAssertEqual(navigationManager[NavigationManager.Routes.recipeList].count, 0)
    }
}
