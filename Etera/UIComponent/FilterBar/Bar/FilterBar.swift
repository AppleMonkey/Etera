//
//  Untitled.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import SwiftUI

struct FilterBar: View {
    
    @State private var viewModel = FilterBarViewModel()
    
    let chipModels: [ChipModel]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 4) {
                ForEach(chipModels) { model in
                    Chip(model: model, isHighlighted: viewModel.isSelectedFilter(model.id)) {
                        viewModel.tap(for: model)
                    }
                }
            }
        }.contentMargins(.horizontal, 16)
    }
}

#Preview {
    FilterBar(chipModels: [
        ChipModel(iconName: "slider.horizontal.3"),
        ChipModel(title: "Sort", iconName: "line.3.horizontal.decrease")
    ])
}
