//
//  Contact.swift
//  CoreDataExample
//
//  Created by Khawla Zarrami on 17/08/2025.
//

import Foundation
import CoreData

final class Contact: NSManagedObject {
    @NSManaged var dob: Date
    @NSManaged var name: String
    @NSManaged var notes: String
    @NSManaged var phoneNumber: String
    @NSManaged var email: String
    @NSManaged var isFavorite: Bool
    
    override func awakeFromInsert() {
        super.awakeFromInsert()
        
        
        setPrimitiveValue(Date.now, forKey: "nob")
        setPrimitiveValue(false, forKey: "isFavorite")
    }
}
