//
//  SearchBar.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

import SwiftUI

struct SearchBar: View {
    
    @Binding var searchTerm: String
    @Binding var searchLocation: String?
    
    var onSearch: (() -> Void)?
    
    @FocusState private var isSearchFieldFocused: Bool
    
    let placeholder: String = "Tell Us what you're in the mood for!"
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color.gray50)
                .padding(.leading, 8)
            VStack(alignment: .leading) {
                TextField(placeholder, text: $searchTerm)
                    .bodyReguler16()
                    .foregroundStyle(Color.gray)
                    .focused($isSearchFieldFocused)
                    .onSubmit {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                            isSearchFieldFocused = false
                        }
                        onSearch?()
                    }
                if let text = searchLocation {
                    Text(text).labelReguler11()
                }
            }
        }
        .frame(height: 48)
        .padding(.vertical, 2)
        .padding(.horizontal, 12)
        .cornerRadius(25.0)
        .background(Color(red: 0.15, green: 0.15, blue: 0.18))
        .clipShape(.capsule)
        .shadow(color: .secondary, radius: 2, x: 2, y: 2)
    }
}


#Preview {
    @Previewable @State var searchTerm: String = "Indian restaurants"
    @Previewable @State var searchLocation: String? = "London - United Kingdom"
    
    SearchBar(searchTerm: $searchTerm, searchLocation: $searchLocation) { print("Search") }
}
