//
//  SearchView.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import SwiftUI

struct SearchView: View {
    @StateObject var vm = SearchViewModel()
    @StateObject var favVM = FavoritesViewModel()

    var body: some View {
        NavigationView {
            VStack {
                TextField("Search books...", text: $vm.query)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                Button("Search") {
                    vm.search()
                }

                if vm.isLoading {
                    ProgressView()
                }

                List(vm.books) { book in
                    HStack {
                        if let url = book.thumbnail,
                           let imageURL = URL(string: url) {
                            AsyncImage(url: imageURL) { image in
                                image.resizable()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 50, height: 70)
                        }

                        VStack(alignment: .leading) {
                            Text(book.title).bold()
                            Text(book.authors?.joined(separator: ", ") ?? "")
                                .font(.subheadline)
                        }

                        Spacer()

                        Button("❤️") {
                            favVM.add(book: book)
                        }
                    }
                }
            }
            .navigationTitle("Search Books")
        }
    }
}
