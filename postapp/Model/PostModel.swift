//
//  PostModel.swift
//  postapp
//
//  Created by hamzhya on 21/08/25.
//

import Foundation

struct Post: Identifiable, Decodable {
    let id: Int
    let title: String
    let body: String
}
