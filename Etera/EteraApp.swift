//
//  EteraApp.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 19/12/2025.
//

import SwiftUI

@main
struct EteraApp: App {
    
    @State private var panelState: PanelState = .partial
    @State private var searchTerm: String = ""
    @State private var searchLocation: String? = nil
    
    var body: some Scene {
        WindowGroup {
            VStack {
                NavigationBar()
                VendorsMapView()
                    .slidingPanel(state: $panelState) {
                        VendorsListView()
                    }
            }
        }
    }
}

#Preview {
    @Previewable @State var panelState: PanelState = .partial
    @Previewable @State var searchTerm: String = ""
    @Previewable @State var searchLocation: String? = nil
    
    VStack {
        NavigationBar()
        VendorsMapView()
            .slidingPanel(state: $panelState) {
                VendorsListView()
            }
    }
}
