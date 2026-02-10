//
//  BiometricService.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import LocalAuthentication

final class BiometricService {
    
    func authenticate(completion: @escaping (Bool, Error?) -> Void) {

        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) {
            context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "Unlock ContentHub") { success, authError in
                DispatchQueue.main.async {
                    if success {
                        completion(true, nil)
                    } else {
                        completion(false, authError)
                    }
                }
            }

        } else {
            completion(false, error)
        }
    }
}

