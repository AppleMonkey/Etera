//
//  FilterBarViewModel.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import Foundation
import Observation

@Observable
class FilterBarViewModel {
    var selectedFilters: [UUID] = []
    
    let reporter: Reporter
    
    init(reporter: Reporter = AppDependencies.shared.reporter) {
        self.reporter = reporter
    }
    
    func tap(for model: ChipModel) {
        if selectedFilters.contains(model.id) {
            selectedFilters.removeAll { $0 == model.id }
        } else {
            selectedFilters.append(model.id)
        }
        
        reporter.report(eventName: "filter_bar_filter_selected",
                        properties: ["filter_name": model.title,
                                     "filter_id": model.id.uuidString])
    }
    
    func isSelectedFilter(_ id: UUID) -> Bool {
        selectedFilters.contains(id)
    }
}
