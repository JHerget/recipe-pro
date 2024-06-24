//
//  File.swift
//  RecipePro
//
//  Created by Jordan Herget on 6/14/24.
//

import Foundation
import SwiftUI

enum HeaderActionType {
    case share, plan, prepare, shop
}

struct HeaderAction: View {
    var title: String
    var icon: Image
    
    var body: some View {
        VStack {
            icon
                .padding(.bottom, 5)
            
            Text(title)
                .font(.footnote)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical)
        .foregroundColor(.accentColor)
        .card()
    }
}

extension HeaderAction {
    init(action: HeaderActionType) {
        switch action {
        case .share:
            self.init(title: "Share", icon: Image(systemName: .share))
        case .plan:
            self.init(title: "Plan", icon: Image(systemName: .calendar))
        case .prepare:
            self.init(title: "Prepare", icon: Image(systemName: .fryingPan))
        case .shop:
            self.init(title: "Shop", icon: Image(systemName: .cart))
        }
    }
}

struct HeaderShareAction: View {
    var body: some View {
        HeaderAction(action: .share)
    }
}

struct HeaderPlanAction: View {
    var body: some View {
        HeaderAction(action: .plan)
    }
}

struct HeaderPrepareAction: View {
    var body: some View {
        HeaderAction(action: .prepare)
    }
}

struct HeaderShopAction: View {
    var body: some View {
        HeaderAction(action: .shop)
    }
}
