//
//  AddIngredientView.swift
//  RecipePro
//
//  Created by Jordan Herget on 1/17/24.
//

import SwiftData
import SwiftUI

struct SearchIngredient: View {
    @State private var viewModel: ViewModel
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        VStack(alignment: .leading) {
            ZStack(alignment: .trailing) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                        .padding(.leading, 8)
                    
                    TextField("Ingredient name", text: $viewModel.ingredientSearch)
                        .focused($isInputFocused)
                }
                
                if(!viewModel.ingredientSearch.isEmpty) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                        .padding(.trailing, 8)
                        .onTapGesture {
                            viewModel.clearSearchInput()
                        }
                        .transition(.scale)
                }
            }
            .padding(.bottom, 3)
            .animation(.default, value: viewModel.ingredientSearch.isEmpty)
            .frame(height: 37)
            .background(.gray.opacity(0.15))
            .cornerRadius(10)
            
            if(isInputFocused) {
                VStack {
                    ScrollView {
                        LazyVStack {
                            ForEach(viewModel.filteredIngredients) { ingredient in
                                VStack(alignment: .leading) {
                                    Text(ingredient.name)
                                        .foregroundStyle(.blue)
                                    
                                    Divider()
                                }
                                .onTapGesture {
                                    viewModel.ingredientTapped(ingredient)
                                }
                            }
                            
                            Button("Add new ingredient") {
                                viewModel.showAddIngredientView()
                            }
                        }
                    }
                    .padding([.top, .bottom], 1)
                }
            }
        }
        .padding(.horizontal)
        .sheet(isPresented: $viewModel.showAddIngredient) {
            AddIngredientView()
                .presentationDetents([.medium])
        }
    }
    
    init(onSelect: @escaping (Ingredient) -> Void) {
        let viewModel = ViewModel(ingredientService: IngredientService.shared, onSelect: onSelect)
        _viewModel = State(initialValue: viewModel)
    }
}

#Preview {
    return SearchIngredient { _ in }
}
