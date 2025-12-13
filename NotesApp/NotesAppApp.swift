//
//  NotesAppApp.swift
//  NotesApp
//
//  Created by Arjun Shenoy on 09/12/25.
//

internal import SwiftUI

@main
struct NotesAppApp: App {
    
    @StateObject var listViewModel: ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ListView()
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .environmentObject(listViewModel)
        }
    }
}
