//
//  Gurmat_Jeevan_JaachApp.swift
//  Gurmat Jeevan Jaach
//
//  Created by Surbhi on 13/10/25.
//

import SwiftUI

@main
struct Gurmat_Jeevan_JaachApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
