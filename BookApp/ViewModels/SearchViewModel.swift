//
//  SearchViewModel.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import Foundation
import Combine

class SearchViewModel: ObservableObject {
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false

    func search() {
        Task {
            isLoading = true
            do {
                books = try await APIService.shared.searchBooks(query: query)
            } catch {
                print(error)
            }
            isLoading = false
        }
    }
}
