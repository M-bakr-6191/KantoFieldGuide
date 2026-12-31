//
//  ContentView.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @AppStorage("favoritePokemonIDs") private var favoritePokemonIDs = ""

    private var favoritePokemon: [Pokemon] {
        let favoriteIDs = FavoritePokemonIDs.parse(favoritePokemonIDs)
        return Pokemon.all.filter { favoriteIDs.contains($0.id) }
    }

    var body: some View {
        VStack {
            TabView(selection: $selectedTab) {
                NavigationStack {
 Pokédex(onFavoriteTap: { selectedTab = 1 })
                }
                .tabItem {
                    Label("Pokédex", systemImage: "book.closed")
                }
                .tag(0)

                NavigationStack {
                    FavoritesView(favorites: favoritePokemon)
                }
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }
                .tag(1)
            }
        }
      
    }
}

#Preview {
    ContentView()
}
