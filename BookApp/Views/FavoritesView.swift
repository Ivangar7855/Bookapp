//
//  FavoritesView.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import SwiftUI

struct FavoritesView: View {
    @StateObject var vm = FavoritesViewModel()

    var body: some View {
        NavigationView {
            List {
                ForEach(vm.favorites) { book in
                    VStack(alignment: .leading) {
                        Text(book.title ?? "")
                        Text(book.authors ?? "")
                            .font(.subheadline)
                    }
                }
                .onDelete { indexSet in
                    indexSet.map { vm.favorites[$0] }.forEach(vm.remove)
                }
            }
            .onAppear { vm.load() }
            .navigationTitle("Favorites")
        }
    }
}
