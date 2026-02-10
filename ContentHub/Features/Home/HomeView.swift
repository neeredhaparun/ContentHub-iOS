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
        //        NavigationView {
        //            content
        //                .navigationTitle("Posts")
        //                .toolbar {
        //                    ToolbarItem(placement: .navigationBarTrailing) {
        //                        Button("Logout") {
        //                            viewModel.logout(appState: appState)
        //                        }
        //                    }
        //                }
        //        }
        //        .onAppear {
        //            viewModel.fetchPosts()
        //        }
        
        
        NavigationView {
            List {
                content
            }
            .listStyle(.plain)
            .navigationTitle("Posts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Logout") {
                        viewModel.logout(appState: appState)
                    }
                }
            }
            .refreshable {
                viewModel.fetchPosts()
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
            HStack {
                Spacer()
                ProgressView()
                Spacer()
            }
            .listRowSeparator(.hidden)
            
        case .empty:
            HStack {
                Spacer()
                Text("No posts available")
                Spacer()
            }
            .listRowSeparator(.hidden)
            
        case .error(let message):
            VStack(spacing: 12) {
                Text(message)
                    .foregroundColor(.red)
                
                Button {
                    viewModel.fetchPosts()
                } label: {
                    Label("Retry", systemImage: "arrow.clockwise")
                        .font(.headline)
                        .foregroundColor(.blue)
                }
            }
            .frame(maxWidth: .infinity)
            .listRowSeparator(.hidden)
            
        case .loaded(let posts):
            ForEach(posts) { post in
                VStack(alignment: .leading, spacing: 8) {
                    Text(post.title).font(.headline)
                    Text(post.body).font(.subheadline)
                }
                .padding(.vertical, 4)
            }
            
            
            
            
            //        case .idle, .loading:
            //            ProgressView()
            //
            //        case .empty:
            //            Text("No posts available")
            //
            //        case .error(let message):
            //            VStack(spacing: 12) {
            //                Text(message)
            //                    .foregroundColor(.red)
            //
            //                Button("Retry") {
            //                    viewModel.fetchPosts()
            //                }
            //            }
            //
            //        case .loaded(let posts):
            //            List(posts) { post in
            //                VStack(alignment: .leading, spacing: 8) {
            //                    Text(post.title).font(.headline)
            //                    Text(post.body).font(.subheadline)
            //                }
            //            }
            //            .refreshable {
            //                viewModel.fetchPosts()
            //            }
        }
    }
}

#Preview {
    HomeView()
}
