//
//  APIService.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import Foundation

class APIService {
    static let shared = APIService()

    func searchBooks(query: String) async throws -> [Book] {
        let urlString = "https://www.googleapis.com/books/v1/volumes?q=\(query)"
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!) else {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let decoded = try JSONDecoder().decode(APIResponse.self, from: data)

        return decoded.items.map {
            Book(
                id: $0.id,
                title: $0.volumeInfo.title,
                authors: $0.volumeInfo.authors,
                publisher: $0.volumeInfo.publisher,
                thumbnail: $0.volumeInfo.imageLinks?.thumbnail,
                description: $0.volumeInfo.description
            )
        }
    }
}

// API structs
struct APIResponse: Codable {
    let items: [Volume]
}

struct Volume: Codable {
    let id: String
    let volumeInfo: VolumeInfo
}

struct VolumeInfo: Codable {
    let title: String
    let authors: [String]?
    let publisher: String?
    let description: String?
    let imageLinks: ImageLinks?
}

struct ImageLinks: Codable {
    let thumbnail: String?
}
