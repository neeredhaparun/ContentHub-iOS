//
//  HomeViewModel.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI
import Combine

final class HomeViewModel: ObservableObject {

    enum ViewState {
        case idle
        case loading
        case loaded([Post])
        case empty
        case error(String)
    }

    @Published private(set) var state: ViewState = .idle
    private let apiClient: APIClientProtocol
    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
    }

    func fetchPosts() {
        state = .loading

        apiClient.request(endpoint: .posts, retry: true) { [weak self]
            (result: Result<PostsResponse, APIError>) in

            DispatchQueue.main.async {

                switch result {

                case .success(let response):
                    if response.posts.isEmpty {
                        self?.state = .empty
                    } else {
                        self?.state = .loaded(response.posts)
                    }

                case .failure(let error):
                    self?.state = .error(self?.message(for: error) ?? "")
                }
            }
        }
    }

    private func message(for error: APIError) -> String {
        switch error {
        case .unauthorized:
            return "Session expired"
        default:
            return "Something went wrong"
        }
    }
    
    func logout(appState: AppState) {
        TokenManager.shared.logout()
        DispatchQueue.main.async {
            withAnimation {
                appState.isAuthenticated = false
                appState.isUnlocked = false
            }
        }
    }
}
