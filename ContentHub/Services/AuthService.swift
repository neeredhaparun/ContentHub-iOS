//
//  AuthService.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import Foundation
import FirebaseAuth

protocol AuthServiceProtocol {
    func login(email: String,
               password: String,
               completion: @escaping (Result<String, Error>) -> Void)
    
    func signup(email: String,
                password: String,
                completion: @escaping (Result<String, Error>) -> Void)
}

final class AuthService: AuthServiceProtocol {
    
    func login(email: String,
               password: String,
               completion: @escaping (Result<String, Error>) -> Void) {
        
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            result?.user.getIDToken { token, error in
                if let token = token {
                    completion(.success(token))
                } else {
                    completion(.failure(error ?? NSError()))
                }
            }
        }
    }
    
    func signup(email: String,
                password: String,
                completion: @escaping (Result<String, Error>) -> Void) {
        
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            self.fetchToken(result: result, completion: completion)
        }
    }
    
    private func fetchToken(result: AuthDataResult?,
                            completion: @escaping (Result<String, Error>) -> Void) {
        
        result?.user.getIDToken { token, error in
            
            if let token = token {
                completion(.success(token))
            } else {
                completion(.failure(error ?? NSError()))
            }
        }
    }
}
