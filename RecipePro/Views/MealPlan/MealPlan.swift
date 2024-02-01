//
//  CalendarView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct MealPlan: View {
    @Environment(\.menuManager) private var menuManager
    @State private var viewModel: MealPlanViewModel
    
    var body: some View {
        NavigationStack {
            Text("Meal Plan")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        MenuButton(action: menuManager.showMenu)
                    }
                }
        }
    }
    
    init() {
        let viewModel = MealPlanViewModel()
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    MealPlan()
}
