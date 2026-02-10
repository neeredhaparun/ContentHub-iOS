//
//  TokenManager.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import FirebaseAuth

final class TokenManager {

    static let shared = TokenManager()

    // MARK: Save Token
    func saveToken(_ token: String) {
        KeychainManager.shared.save(token: token)
    }

    // MARK: Validate Token
    func hasValidToken() -> Bool {
        let tokenExists = KeychainManager.shared.fetchToken() != nil
        return tokenExists
    }

    // MARK: Refresh Token
    func refreshToken(completion: @escaping (Bool) -> Void) {

        Auth.auth().currentUser?.getIDTokenForcingRefresh(true) { token, error in
            if let token = token {
                KeychainManager.shared.save(token: token)
                completion(true)
            } else {
                completion(false)
            }
        }
    }

    // MARK: Logout
    func logout() {
        try? Auth.auth().signOut()
        KeychainManager.shared.deleteToken()
    }
}

