//
//  Chip.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import SwiftUI

struct Chip: View {
    let model: ChipModel
    var isHighlighted: Bool = false
    var action: () -> Void = { }
    
    var body: some View {
        Button(action: action) {
            HStack (spacing: 4){
                if let iconName = model.iconName {
                    Image(systemName: iconName).frame(width: 16, height: 16, alignment: .center)
                }
                
                if let title = model.title {
                    Text(title).labelMid14().foregroundStyle(Color.gray)
                }
                
                if model.hasDropDowm {
                    Image(systemName: "chevron.down").frame(width: 16, height: 16, alignment: .center)
                }
            }
        }.buttonStyle(ChipStyle(isHighlighted: isHighlighted))
    }
}

struct ChipStyle: ButtonStyle {
    var isHighlighted: Bool
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(isHighlighted ? Color.secondary : Color.black70)
            .foregroundStyle(.white)
            .clipShape(Capsule())
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
            
    }
}

#Preview {
    Chip(model: ChipModel(title: "Hello", type: .dropdown))
}
