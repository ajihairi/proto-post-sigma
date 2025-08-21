//
//  PostListView.swift
//  postapp
//
//  Created by hamzhya on 21/08/25.
//

import SwiftUI

struct PostListView: View {
    @StateObject private var viewModel = PostViewModel()

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Loading Post...")
                        .font(.title3)
                } else {
                    List(viewModel.posts) { post in
                        NavigationLink(destination: PostDetailView(post: post)) {
                            Text(post.title)
                                .lineLimit(1)
                                .font(.headline)
                                .foregroundColor(.primaryApp)
                        }
                    }
                }
            }
            .navigationTitle("Post Lists")
            .task {
                await viewModel.loadPosts()
            }
            .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("Okay") {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
}

struct PostListView_Previews: PreviewProvider {
    static var previews: some View {
        PostListView()
    }
}
