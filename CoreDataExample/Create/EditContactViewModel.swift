//
//  EditContactViewModel.swift
//  CoreDataExample
//
//  Created by Khawla Zarrami on 19/08/2025.
//

import Foundation
import CoreData

final class EditContactViewModel: ObservableObject {
    @Published var contact: Contact
    let isNew:Bool
    private let provider: ContactsProvider

    
    private let context: NSManagedObjectContext
    
    init(provider: ContactsProvider,contact: Contact? = nil) {
        self.provider = provider
        self.context = provider.newContext
        if let contact, let existingContactCopy = provider.exisits(contact, in: context) {
        //if let contact, let existingContactCopy = try? context.existingObject(with: contact.objectID) as? Contact {
            self.contact = existingContactCopy
            self.isNew = false
        } else {
            self.contact = Contact(context: self.context)
            self.isNew = true
        }
    }
    
    func save() throws {
       // if context.hasChanges {
        //    try context.save()
       // }
        try provider.persist(in: context)
        
    }
    
}
