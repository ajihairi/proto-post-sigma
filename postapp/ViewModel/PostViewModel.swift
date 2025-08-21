//
//  PostViewModel.swift
//  postapp
//
//  Created by hamzhya on 21/08/25.
//

import Foundation

@MainActor
class PostViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil

    private let service = PostService()

    func loadPosts() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetchedPosts = try await service.fetchPosts()
            posts = fetchedPosts
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
