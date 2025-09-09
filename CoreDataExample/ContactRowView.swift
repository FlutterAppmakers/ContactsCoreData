//
//  ContactRowView.swift
//  CoreDataExample
//
//  Created by Khawla Zarrami on 17/08/2025.
//

import SwiftUI

struct ContactRowView: View {
    @ObservedObject var  contact: Contact
    let provider: ContactsProvider
    
    @Environment(\.managedObjectContext) private var moc
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
           
            Text("\(contact.formattedName)")
                .font(.system(size: 26, design: .rounded).bold())
            Text(contact.email)
                .font(.callout.bold())
            
            Text(contact.phoneNumber)
                .font(.callout.bold())
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .topTrailing) {
            
            Button {
                toggleFav()
            } label: {
                Image(systemName: "star")
                    .font(.title3)
                    .symbolVariant(.fill)
                    .foregroundColor(contact.isFavorite ? .yellow : .gray.opacity(0.3))
            }
            .buttonStyle(.plain)

        }
    }
}

#Preview {
    let previewProvider = ContactsProvider.shared
    ContactRowView(contact: .preview(context: previewProvider.viewContext), provider: previewProvider)
}


private extension ContactRowView {
    
    func toggleFav() {
        contact.isFavorite.toggle()
        do {
           // if moc.hasChanges {
           //     try moc.save()
          //  }
           try  provider.persist(in: moc)
        }catch {
            print(error)
        }
    }
}
