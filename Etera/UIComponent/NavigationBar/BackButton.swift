//
//  Untitled.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

import SwiftUI

struct BackButton: View {
    var body: some View {
        Button(action: {}) {
            Image(systemName: "chevron.left")
                .font(.title2)
                .foregroundStyle(Color(.white))
        }
        .frame(width: 40, height: 40)
        .background(Color(red: 0.15, green: 0.15, blue: 0.18))
        .clipShape(.circle)
    }
}

#Preview {
    BackButton()
}
