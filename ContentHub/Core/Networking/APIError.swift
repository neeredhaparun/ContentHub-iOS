//
//  APIError.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case unauthorized
    case network(Error)
}
