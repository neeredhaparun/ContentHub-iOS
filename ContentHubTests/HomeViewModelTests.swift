//
//  HomeViewModelTests.swift
//  ContentHub
//
//  Created by Neeredha P Arun on 10/02/26.
//

import XCTest
@testable import ContentHub

final class HomeViewModelTests: XCTestCase {

    func testFetchPostsSuccess() {
        let expectation = XCTestExpectation(description: "Posts loaded")
        let mockAPI = MockAPIClient()

        mockAPI.mockResult = .success(
            PostsResponse(posts: [
                Post(id: 1, title: "Test", body: "Body")
            ])
        )

        let viewModel = HomeViewModel(apiClient: mockAPI)

        viewModel.fetchPosts()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            
            if case .loaded(let posts) = viewModel.state {
                XCTAssertEqual(posts.count, 1)
                expectation.fulfill()
            } else {
                XCTFail("Expected loaded state")
            }
        }
        
        wait(for: [expectation], timeout: 1)
    }

    func testFetchPostsEmpty() {
        let expectation = XCTestExpectation(description: "Empty posts")
        let mockAPI = MockAPIClient()
        mockAPI.mockResult = .success(PostsResponse(posts: []))

        let viewModel = HomeViewModel(apiClient: mockAPI)

        viewModel.fetchPosts()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            
            if case .empty = viewModel.state {
                expectation.fulfill()
            } else {
                XCTFail("Expected empty state")
            }
        }
        
        wait(for: [expectation], timeout: 1)
    }

    func testFetchPostsFailure() {
        let expectation = XCTestExpectation(description: "Error state")
        let mockAPI = MockAPIClient()
        mockAPI.mockResult = .failure(.invalidResponse)

        let viewModel = HomeViewModel(apiClient: mockAPI)

        viewModel.fetchPosts()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            
            if case .error = viewModel.state {
                expectation.fulfill()
            } else {
                XCTFail("Expected error state")
            }
        }
        
        wait(for: [expectation], timeout: 1)
    }
}
