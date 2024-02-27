//
//  WrappingHStack.swift
//  RecipePro
//
//  Created by Jordan Herget on 2/11/24.
//

import Foundation
import SwiftUI

struct WrappingHStack: Layout {
    let spacing: CGFloat
    
    init(spacing: CGFloat = 1) {
        self.spacing = spacing
    }
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        var numRows = CGFloat(1)
        var currentRowWidth = CGFloat.zero
        var maxRowWidth = CGFloat.zero
        let maxRowHeight = subviews.map { $0.sizeThatFits(proposal).height }.max() ?? 0
        
        for subview in subviews {
            let subviewSize = subview.sizeThatFits(proposal)
            let proposedWidth = proposal.width ?? .infinity
            
            if currentRowWidth + subviewSize.width + spacing > proposedWidth {
                currentRowWidth = 0
                numRows += 1
            }
            
            currentRowWidth += subviewSize.width + spacing
            maxRowWidth = max(maxRowWidth, currentRowWidth)
        }
        
        return CGSize(width: min(maxRowWidth, .infinity), height: maxRowHeight*numRows + spacing*numRows)
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var currentX = bounds.minX
        var currentY = bounds.minY
        
        for subview in subviews {
            let subviewSize = subview.sizeThatFits(proposal)
            
            if currentX + subviewSize.width > bounds.maxX {
                currentX = bounds.minX
                currentY += subviewSize.height + spacing
            }
            
            subview.place(at: CGPoint(x: currentX, y: currentY), anchor: .topLeading, proposal: ProposedViewSize(width: subviewSize.width, height: subviewSize.height))
            
            currentX += subviewSize.width + spacing
        }
    }
}
