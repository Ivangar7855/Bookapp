//
//  FavoritesViewModel.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import Foundation
import CoreData
import Combine

class FavoritesViewModel: ObservableObject {
    @Published var favorites: [BookEntity] = []
    private let context = PersistenceController.shared.container.viewContext

    func load() {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        favorites = (try? context.fetch(request)) ?? []
    }

    func add(book: Book) {
        let entity = BookEntity(context: context)
        entity.id = book.id
        entity.title = book.title
        entity.authors = book.authors?.joined(separator: ", ")
        entity.publisher = book.publisher
        entity.thumbnail = book.thumbnail
        entity.desc = book.description

        try? context.save()
        load()
    }

    func remove(book: BookEntity) {
        context.delete(book)
        try? context.save()
        load()
    }
}
