//
//  ContentView.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI
import CoreData

struct ContentView: View {

    @EnvironmentObject var appState: AppState
    
    var body: some View {
        Group {
            if !appState.isAuthenticated {
                LoginView()
            } else if !appState.isUnlocked {
                LockView()
            } else {
                HomeView()
            }
        }
    }
}


#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
