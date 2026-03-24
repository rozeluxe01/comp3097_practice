//
//  ActivityTrackerApp.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//

import SwiftUI
import CoreData

@main
struct ActivityTrackerApp: App {
    
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext,
                             persistenceController.container.viewContext)
        }
    }
}
