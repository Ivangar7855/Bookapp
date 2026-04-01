//
//  ContentView.swift
//  BookApp
//
//  Created by Ivanov Garcia on 4/1/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SearchView()
                .tabItem { Label("Search", systemImage: "magnifyingglass") }

            FavoritesView()
                .tabItem { Label("Favorites", systemImage: "heart") }
        }
    }
}
