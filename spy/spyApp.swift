//
//  spyApp.swift
//  spy
//
//  Created by Alex on 18.11.25.
//

import SwiftUI

@main
struct spyApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
