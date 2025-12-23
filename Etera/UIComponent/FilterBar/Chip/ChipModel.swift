//
//  ChipModel.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import Foundation

struct ChipModel: Identifiable, Hashable {
    let id = UUID()
    let title: String?
    let iconName: String?
    let hasDropDowm: Bool
    let type: ChipType
    
    init(title: String? = nil,
         iconName: String? = nil,
         hasDropDowm: Bool = false,
         type: ChipType = .toggle) {
        self.title = title
        self.iconName = iconName
        self.hasDropDowm = hasDropDowm
        self.type = type
    }
    
    enum ChipType: String, Hashable {
        case dropdown, toggle
    }
}
