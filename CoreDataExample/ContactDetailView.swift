//
//  ContactDetailView.swift
//  CoreDataExample
//
//  Created by Khawla Zarrami on 17/08/2025.
//

import SwiftUI

struct ContactDetailView: View {
    var body: some View {
        List {
            Section("General") {
                LabeledContent {
                    Text("Email Here")
                } label: {
                    Text("Email")
                }
                
                LabeledContent {
                    Text("Phone Number Here")
                } label: {
                    Text("Phone Number")
                }

                LabeledContent {
                    Text("Phone Number Here")
                } label: {
                    Text("Birthday")
                }
                

                
            }
            
            Section ("Notes"){
                Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.")
            }
        }
        .navigationTitle("Name Here")
    }
}

#Preview {
    NavigationStack {
        ContactDetailView()
    }
    
}
