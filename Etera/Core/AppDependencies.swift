//
//  AppDependencies.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

/**
 AppDependencies serves as a central registery for the application service layer
 it facilitate dependency injection, decoupling the business logic from concrete implementation
 to insure the system remains modular, testable and maintainable
 */

struct AppDependencies: Sendable {
    
    let reporter: Reporter = AppReporter.shared
    
    static let shared: AppDependencies = .init()
    private init() {}
}
