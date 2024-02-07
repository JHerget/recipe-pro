//
//  CalendarView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/23/24.
//

import SwiftUI

struct MealPlan: View {
    @State private var viewModel = MealPlanViewModel()
    
    var body: some View {
        Text("Meal Plan")
    }
}

#Preview {
    MealPlan()
}
