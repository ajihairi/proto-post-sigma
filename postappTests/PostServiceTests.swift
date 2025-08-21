//
//  PostServiceTests.swift
//  postapp
//
//  Created by hamzhya on 21/08/25.
//


import XCTest
@testable import postapp

class PostServiceTests: XCTestCase {
    func testFetchPosts_Success() async throws {
        let service = PostService()
        let posts = try await service.fetchPosts()
        XCTAssertFalse(posts.isEmpty)
        XCTAssertEqual(posts.first?.id, 1)
    }
}
