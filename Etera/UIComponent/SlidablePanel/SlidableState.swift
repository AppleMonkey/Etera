//
//  SlidableState.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

protocol SlidableState: CaseIterable {
    init(offset: Double, containerHeight height: Double)
    func visibleAreaOffset(containerHeight height: Double) -> Double
}
