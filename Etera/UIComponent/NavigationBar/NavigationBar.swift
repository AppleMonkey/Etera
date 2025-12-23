//
//  NavigationBar.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

import SwiftUI

struct NavigationBar: View {
    
    @State var searchBarViewModel: SearchBarViewModel = SearchBarViewModel()
    @State var filterBarViewModel: FilterBarViewModel = FilterBarViewModel()
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 8) {
                BackButton()
                SearchBar(
                    searchTerm: $searchBarViewModel.searchText,
                    searchLocation: $searchBarViewModel.searchLocation
                ) { searchBarViewModel.search() }
            }
            .padding(.horizontal, 16)
            .background(.background)
            
            FilterBar(chipModels: chipsModelMock)
        }.padding(.vertical, 8)
    }
}

#Preview {    
    NavigationBar()
}
