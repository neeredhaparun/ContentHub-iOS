//
//  APIClient.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import Foundation

final class APIClient: APIClientProtocol {

    func request<T: Decodable>(
        endpoint: Endpoint,
        retry: Bool = true,
        completion: @escaping (Result<T, APIError>) -> Void
    ) {

        guard let url = endpoint.url else {
            completion(.failure(.invalidURL))
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        // Attach token if exists
        if let token = KeychainManager.shared.fetchToken() {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        URLSession.shared.dataTask(with: request) { data, response, error in

            if let error = error {
                completion(.failure(.network(error)))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(.invalidResponse))
                return
            }

            if httpResponse.statusCode == 401 {
                self.handleUnauthorized(
                    endpoint: endpoint,
                    retry: retry,
                    completion: completion
                )
                return
            }

            guard let data = data else {
                completion(.failure(.invalidResponse))
                return
            }

            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(.decodingError))
            }

        }.resume()
    }
    
    private func handleUnauthorized<T: Decodable>(
            endpoint: Endpoint,
            retry: Bool,
            completion: @escaping (Result<T, APIError>) -> Void
        ) {

            guard retry else {
                TokenManager.shared.logout()
                completion(.failure(.unauthorized))
                return
            }

            TokenManager.shared.refreshToken { success in

                if success {
                    self.request(
                        endpoint: endpoint,
                        retry: false,
                        completion: completion
                    )
                } else {
                    TokenManager.shared.logout()
                    completion(.failure(.unauthorized))
                }
            }
        }
}
