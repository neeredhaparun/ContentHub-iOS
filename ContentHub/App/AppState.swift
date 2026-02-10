//
//  AppState.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI
import Combine

final class AppState: ObservableObject {

    @Published var isAuthenticated: Bool = false
    @Published var isUnlocked: Bool = false
}
