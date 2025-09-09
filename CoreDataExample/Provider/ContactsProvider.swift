//
//  ContactsProvider.swift
//  CoreDataExample
//
//  Created by Khawla Zarrami on 17/08/2025.
//
import Foundation
import CoreData


final class ContactsProvider {
    
    static let shared = ContactsProvider()
    private let persistentContainer: NSPersistentContainer
    
    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "ContactsDataModel")
        persistentContainer.viewContext.automaticallyMergesChangesFromParent = true
        persistentContainer.loadPersistentStores { _, error in
            if let error {
                fatalError("unable to load store with error: \(error)")
            }
        }
        
    }
}
