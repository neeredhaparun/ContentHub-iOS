//
//  APIClientProtocol.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 10/02/26.
//

protocol APIClientProtocol {
    func request<T: Decodable>(
        endpoint: Endpoint,
        retry: Bool,
        completion: @escaping (Result<T, APIError>) -> Void
    )
}
