//
//  CoreDataTestApp.swift
//  CoreDataTest
//
//  Created by Amir on 16.12.26.
//

import SwiftUI
import CoreData

@main
struct CoreDataTestApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
