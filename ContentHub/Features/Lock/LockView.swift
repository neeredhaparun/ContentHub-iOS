//
//  LockView.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI
import LocalAuthentication

struct LockView: View {
    
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = LockViewModel()
    @State private var failureCount = 0
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Unlock ContentHub")
                .font(.title)
            
            Button("Authenticate") {
                viewModel.authenticate(appState: appState)
            }
        }
    }
}

#Preview {
    LockView()
}
