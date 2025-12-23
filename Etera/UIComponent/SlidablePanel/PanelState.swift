//
//  PanelState.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//


/***
 To Add more states, consider that the states are ordered
 */
enum PanelState: SlidableState {
    case hidden, partial, full
    
    init(offset: Double, containerHeight height: Double) {
        guard height > 0 else {
            self = .hidden
            return
        }
        
        let ratio = (height - offset) / height
        self = Self.snap(to: ratio)
    }
    
    func visibleAreaOffset(containerHeight height: Double) -> Double {
        height - self.revealedHeight(containerHeight: height)
    }
    
}

private extension PanelState {
    
    static func snap(to progress: Double) -> Self {
        return Self.allCases.first { $0.snapBoundary() > progress.clamped } ?? .full
    }
    
    func revealedHeight(containerHeight height: Double) -> Double {
        self.snapPosition() * height
    }
    
    func snapPosition() -> Double {
        let numberOfStates = Self.allCases.count
        let numberOfSteps = numberOfStates - 1
        let stateIndex = Self.allCases.firstIndex(of: self) ?? 0
        
        return Double(stateIndex) / Double(numberOfSteps)
    }
    
    func span() -> Double {
        let cases = Self.allCases
        let stepSize = cases.count - 1
        
        let isEdgeCase = [cases.first, cases.last].contains(self)
        let weight = isEdgeCase ? 0.5 : 1.0
        
        return weight / Double(stepSize)
    }
    
    func snapBoundary() -> Double {
        let cases = Self.allCases
        let index = cases.firstIndex(of: self) ?? 0
        
        return cases
            .prefix(through: index)
            .map { $0.span() }
            .reduce(0, +)
    }
}
