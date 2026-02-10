//
//  Endpoint.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 09/02/26.
//

import Foundation

enum Endpoint {
    case posts

    var url: URL? {
        switch self {
        case .posts:
            return URL(string: "https://dummyjson.com/posts")
        }
    }
}
