//
//  KeychainManager.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import Foundation
import Security

final class KeychainManager {

    static let shared = KeychainManager()

    private let service = "ContentHubService"
    private let account = "firebaseToken"

    // MARK: Save Token
    func save(token: String) {

        let data = token.data(using: .utf8)!
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        let attributes: [String: Any] = [ kSecValueData as String: data ]

        let status = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)

        if status == errSecSuccess {
            return
        }

        // If token does not exist → Add new
        var newQuery = query
        newQuery[kSecValueData as String] = data

        let addStatus = SecItemAdd(newQuery as CFDictionary, nil)

    }


    // MARK: Fetch Token
    func fetchToken() -> String? {

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true
        ]

        var dataTypeRef: AnyObject?

        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)

        if status == errSecSuccess,
           let data = dataTypeRef as? Data,
           let token = String(data: data, encoding: .utf8) {
            return token
        }
        
        return nil
    }

    // MARK: Delete Token
    func deleteToken() {

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        SecItemDelete(query as CFDictionary)
    }
}
