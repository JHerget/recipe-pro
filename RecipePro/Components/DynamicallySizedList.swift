//
//  Test.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/23/24.
//

import SwiftUI

struct DynamicallySizedList<T, Content: View>: View {
    @State private var rowHeights: [Int: CGFloat] = [:]
    
    @Binding var data: [T]
    var move: ((IndexSet, Int) -> Void)?
    @ViewBuilder var content: (T) -> Content
    
    var totalHeight: CGFloat {
        rowHeights.values.reduce(1, +)
    }
    
    var body: some View {
        List {
            ForEach(data.indices, id: \.self) { index in
                MeasurableRow(index: index) { height, rowIndex in
                    rowHeights[rowIndex] = height
                } content: {
                    content(data[index])
                        .frame(maxHeight: .infinity)
                }
            }
            .onMove(perform: move ?? defaultMove)
        }
        .scrollDisabled(true)
        .listStyle(.plain)
        .frame(height: totalHeight)
        .card()
    }
}

extension DynamicallySizedList {
    init(_ data: [T], @ViewBuilder content: @escaping (T) -> Content) {
        _data = .constant(data)
        self.content = content
    }
    
    init(_ data: Binding<[T]>, @ViewBuilder content: @escaping (T) -> Content) {
        _data = data
        self.content = content
    }
    
    init(_ data: Binding<[T]>, move: @escaping (IndexSet, Int) -> Void, @ViewBuilder content: @escaping (T) -> Content) {
        _data = data
        self.move = move
        self.content = content
    }
    
    func defaultMove(from source: IndexSet, to destination: Int) {
        data.move(fromOffsets: source, toOffset: destination)
    }
}

struct MeasurableRow<Content: View>: View {
    var index: Int
    var heightChanged: (CGFloat, Int) -> Void
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        content()
            .background(GeometryReader { geo in
                Color.clear
                    .onAppear {
                        heightChanged(geo.size.height + 8, index)
                    }
                    .onChange(of: geo.size.height) { oldHeight, newHeight in
                        heightChanged(newHeight + 8, index)
                    }
            })
    }
}

#Preview {
    VStack {
        DynamicallySizedList(["Row 1", "Row 2", "Row 3"]) { value in
            Text(value)
        }
        
        DynamicallySizedList(.constant(["Row 1", "Row 2", "Row 3"])) { value in
            Text(value)
        }
        .environment(\.editMode, .constant(EditMode.active))
    }
}
