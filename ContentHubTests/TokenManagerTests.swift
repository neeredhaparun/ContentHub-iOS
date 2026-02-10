//
//  TokenManagerTests.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 10/02/26.
//

import XCTest
@testable import ContentHub

final class TokenManagerTests: XCTestCase {

    func testSaveToken() {

        let token = "testToken"
        TokenManager.shared.saveToken(token)

        let savedToken = KeychainManager.shared.fetchToken()

        XCTAssertEqual(savedToken, token)
    }

    func testLogoutDeletesToken() {

        TokenManager.shared.saveToken("tempToken")
        TokenManager.shared.logout()

        let token = KeychainManager.shared.fetchToken()

        XCTAssertNil(token)
    }
}
