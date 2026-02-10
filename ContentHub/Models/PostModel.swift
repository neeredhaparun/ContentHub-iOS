//
//  PostModel.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

struct Post: Codable, Identifiable {
    let id: Int
    let title: String
    let body: String
}

struct PostsResponse: Codable {
    let posts: [Post]
}
