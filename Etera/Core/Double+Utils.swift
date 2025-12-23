//
//  Double+Utils.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

extension Double {
    var clamped: Double {
        min(max(self, 0), 1)
    }
}
