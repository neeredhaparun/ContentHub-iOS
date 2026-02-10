//
//  MockAPIClient.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 10/02/26.
//

@testable import ContentHub

class MockAPIClient: APIClientProtocol {

    var mockResult: Result<PostsResponse, APIError>?

    func request<T>(
        endpoint: Endpoint,
        retry: Bool,
        completion: @escaping (Result<T, APIError>) -> Void
    ) where T: Decodable {

        if let result = mockResult as? Result<T, APIError> {
            completion(result)
        }
    }
}

