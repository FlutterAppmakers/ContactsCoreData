//
//  CoreDataExampleApp.swift
//  CoreDataExample
//
//  Created by Khawla Zarrami on 16/08/2025.
//

import SwiftUI

@main
struct CoreDataExampleApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, ContactsProvider.shared.viewContext)
        }
    }
}
