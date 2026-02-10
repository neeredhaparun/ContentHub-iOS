//
//  ContentHubApp.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI
import CoreData
import FirebaseCore

@main
struct ContentHubApp: App {
    @StateObject private var appState = AppState()
    @Environment(\.scenePhase) private var scenePhase
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .onAppear {
                    checkAuthentication()
                }
        }
        .onChange(of: scenePhase) { phase in
            if phase == .background {
                appState.isUnlocked = false
            }
        }
    }
    
    private func checkAuthentication() {
        if TokenManager.shared.hasValidToken() {
            appState.isAuthenticated = true
        }
    }
}
