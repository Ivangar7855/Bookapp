//
//  BookAppApp.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import SwiftUI
import CoreData

@main
struct BookAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
