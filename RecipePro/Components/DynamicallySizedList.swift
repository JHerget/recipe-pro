//
//  Test.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/23/24.
//

import SwiftData
import SwiftUI

struct DynamicallySizedList<T: Identifiable, Content: View>: View {
    @State private var rowHeights: [AnyHashable: CGFloat] = [:]
    
    @Binding var data: [T]
    var move: ((IndexSet, Int) -> Void)?
    var delete: ((IndexSet) -> Void)?
    @ViewBuilder var content: (Binding<T>) -> Content
    
    var totalHeight: CGFloat {
        rowHeights.values.reduce(1, +)
    }
    
    var body: some View {
        List {
            if move != nil {
                movableRowContent
            } else if delete != nil {
                deletableRowContent
            } else {
                rowContent
            }
        }
        .scrollDisabled(true)
        .listStyle(.plain)
        .frame(height: totalHeight)
        .card()
    }
}

extension DynamicallySizedList {
    init(_ data: [T], @ViewBuilder content: @escaping (Binding<T>) -> Content) {
        _data = .constant(data)
        self.content = content
    }
    
    init(_ data: Binding<[T]>, move: @escaping (IndexSet, Int) -> Void, @ViewBuilder content: @escaping (Binding<T>) -> Content) {
        _data = data
        self.move = move
        self.content = content
    }
    
    init(_ data: Binding<[T]>, delete: @escaping (IndexSet) -> Void, @ViewBuilder content: @escaping (Binding<T>) -> Content) {
        _data = data
        self.delete = delete
        self.content = content
    }
}

extension DynamicallySizedList {
    @ViewBuilder var rowContent: some View {
        ForEach($data) { $value in
            MeasurableRow(id: value.id) { height, rowId in
                rowHeights[rowId] = height
            } content: {
                content($value)
                    .frame(maxHeight: .infinity)
            }
        }
    }
    
    @ViewBuilder var movableRowContent: some View {
        ForEach($data) { $value in
            MeasurableRow(id: value.id) { height, rowId in
                rowHeights[rowId] = height
            } content: {
                content($value)
                    .frame(maxHeight: .infinity)
            }
        }
        .onMove(perform: move)
    }
    
    @ViewBuilder var deletableRowContent: some View {
        ForEach($data) { $value in
            MeasurableRow(id: value.id) { height, rowId in
                rowHeights[rowId] = height
            } content: {
                content($value)
                    .frame(maxHeight: .infinity)
            }
        }
        .onDelete(perform: delete)
    }
}

struct MeasurableRow<Content: View>: View {
    var id: AnyHashable
    var heightChanged: (CGFloat, AnyHashable) -> Void
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        content()
            .background(GeometryReader { geo in
                Color.clear
                    .onAppear {
                        heightChanged(geo.size.height + 8, id)
                    }
                    .onDisappear {
                        heightChanged(0, id)
                    }
                    .onChange(of: geo.size.height) { oldHeight, newHeight in
                        heightChanged(newHeight + 8, id)
                    }
            })
    }
}
