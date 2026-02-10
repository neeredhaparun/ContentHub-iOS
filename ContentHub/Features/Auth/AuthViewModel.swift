//
//  AuthViewModel.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI
import Combine

final class AuthViewModel: ObservableObject {

    @Published var email: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String?
    @Published var isLoading: Bool = false

    private let authService: AuthServiceProtocol

    init(authService: AuthServiceProtocol = AuthService()) {
        self.authService = authService
    }

    // MARK: - Login
    func login(appState: AppState) {

        isLoading = true
        errorMessage = nil

        authService.login(email: email, password: password) { [weak self] result in

            DispatchQueue.main.async {

                self?.isLoading = false

                switch result {

                case .success(let token):
                    TokenManager.shared.saveToken(token)

                    appState.isAuthenticated = true
                    appState.isUnlocked = true

                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    // MARK: - SignUp
    func signup(appState: AppState) {

        isLoading = true
        errorMessage = nil

        authService.signup(email: email, password: password) { [weak self] result in

            DispatchQueue.main.async {

                self?.isLoading = false

                switch result {

                case .success(let token):
                    TokenManager.shared.saveToken(token)

                    appState.isAuthenticated = true
                    appState.isUnlocked = true

                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}


