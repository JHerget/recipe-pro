//
//  CalendarView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct MealPlan: View {
    @Environment(\.showMenu) private var showMenu
    @State private var viewModel: MealPlanViewModel
    
    var body: some View {
        Text("Meal Plan")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    MenuButton(action: showMenu)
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
