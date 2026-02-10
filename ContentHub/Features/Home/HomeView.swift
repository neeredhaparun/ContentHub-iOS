//
//  HomeView.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import SwiftUI

struct HomeView: View {
    
    @EnvironmentObject var appState: AppState
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            content
                .navigationTitle("Posts")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Logout") {
                            viewModel.logout(appState: appState)
                        }
                    }
                }
        }
        .onAppear {
            viewModel.fetchPosts()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        
        switch viewModel.state {
            
        case .idle, .loading:
            ProgressView()
            
        case .empty:
            Text("No posts available")
            
        case .error(let message):
            Text(message).foregroundColor(.red)
            
        case .loaded(let posts):
            List(posts) { post in
                VStack(alignment: .leading, spacing: 8) {
                    Text(post.title).font(.headline)
                    Text(post.body).font(.subheadline)
                }
            }
            .refreshable {
                viewModel.fetchPosts()
            }
        }
    }
}

#Preview {
    HomeView()
}
