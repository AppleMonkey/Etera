//
//  Reporter.swift
//  Etera
//
//  Created by Ahmad Al-Attal on 22/12/2025.
//

/**
 Repoter acts as a central engin for application observability, it's responsible about processing and routing telemetary data -
 lincluding Logs, events, analytical data and performance metrices - to internal and external services.
 */
protocol Reporter {
    func report(eventName: String, properties: [String: Sendable]?)
}

@MainActor
final class AppReporter: Reporter {
    
    static let shared = AppReporter()
    private init() { }
    
    
    /// Records an event and it''s associated metadata
    /// - Parameters:
    ///     - eventName: Unique identifier for the event
    ///     - properties: a collection of contextual metadata to be routed to the telemetary provider like Adjust and NewRelic
    func report(eventName: String, properties: [String: Sendable]? = nil) {
        // TODO: Add a proper implementation
        print("Event reported:\(eventName)")
        if let properties {
            print("with extraInfo:\(properties)")
        }
    }
}
