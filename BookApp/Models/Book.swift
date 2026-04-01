//
//  Book.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import Foundation

struct Book: Identifiable, Codable {
    let id: String
    let title: String
    let authors: [String]?
    let publisher: String?
    let thumbnail: String?
    let description: String?
}
