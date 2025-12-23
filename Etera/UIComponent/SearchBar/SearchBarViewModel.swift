//
//  SearchBarViewModel.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

import SwiftUI
import Observation

@Observable
class SearchBarViewModel {
    var searchText: String
    var searchLocation: String?
    
    private let reporter: Reporter
    
    init(searchText: String = "",
         searchLocation: String? = nil,
         reporter: Reporter = AppDependencies.shared.reporter) {
        self.searchText = searchText
        self.searchLocation = searchLocation
        self.reporter = reporter
    }
    
    func search() {
        //TODO: Add Search logic,
        reporter.report(eventName: "SearchTriggered",
                        properties: [
                            "searchTerm": searchText
                        ])
    }
}
