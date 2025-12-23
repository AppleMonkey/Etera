//
//  VendorModel.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 23/12/2025.
//

import Foundation

struct VendorModel: Identifiable {
    let id = UUID()
    let name: String
    let rating: Double
    let category: String
    let location: String
    let status: String
    let distance: String
    let imageNames: [String]
    let reviewQuote: String
}
