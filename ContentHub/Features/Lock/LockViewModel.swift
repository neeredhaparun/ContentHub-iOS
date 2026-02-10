//
//  LockViewModel.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 10/02/26.
//

import SwiftUI
import Combine
import LocalAuthentication

final class LockViewModel: ObservableObject {

    private let biometricService = BiometricService()

    @Published var failureCount = 0

    func authenticate(appState: AppState) {

        biometricService.authenticate { [weak self] success, error in
            guard let self else { return }

            if success {
                DispatchQueue.main.async {
                    appState.isUnlocked = true
                    self.failureCount = 0
                }
                return
            }
            
            DispatchQueue.main.async {
                self.failureCount += 1
                
                if self.failureCount >= 3 {
                    self.logout(appState: appState)
                }
            }
        }
    }

    private func logout(appState: AppState) {
        TokenManager.shared.logout()
        appState.isAuthenticated = false
        appState.isUnlocked = false
    }
}
