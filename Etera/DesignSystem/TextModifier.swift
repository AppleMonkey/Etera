//
//  FontModifier.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

import SwiftUI

extension View {
    func bodyReguler16() -> some View {
        self.modifier(BodyReguler16())
    }
    
    func labelReguler11() -> some View {
        self.modifier(LabelReguler11())
    }
    
    func labelMid14() -> some View {
        self.modifier(LabelMid14())
    }
}

struct BodyReguler16: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.custom("YourFontName-Regular", size: 16))
            .fontWeight(.regular)
            .tracking(0)
            .lineSpacing(2.14)
            .textFieldStyle(.plain)
            .foregroundStyle(Color.gray50)
    }
}

struct LabelReguler11: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.custom("YourFontName-Regular", size: 11))
            .fontWeight(.regular)
            .tracking(0)
            .lineSpacing(2.14)
            .textFieldStyle(.plain)
            .foregroundStyle(Color.gray50)
    }
}

struct LabelMid14: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.custom("YourFontName-Regular", size: 14))
            .fontWeight(.semibold)
            .tracking(0)
            .lineSpacing(2.14)
            .textFieldStyle(.plain)
            .foregroundStyle(Color.gray50)
    }
}

