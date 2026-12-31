//
//  FavoritesView.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//



import SwiftUI

struct FavoritesView: View {
    let favorites: [Pokemon]
    var onSelect: ((Pokemon) -> Void)? = nil

    private let columns = [
        GridItem(.flexible(), spacing: 14, alignment: .top),
        GridItem(.flexible(), spacing: 14, alignment: .top)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                headerSection

                if favorites.isEmpty {
                    emptyState
                } else {
                    HStack(alignment: .firstTextBaseline) {
                        Text("Saved Pokémon")
                            .font(.title2.weight(.bold))
                            .tracking(-0.5)
                            .foregroundStyle(Guide.ink)

                        Spacer()

                        Text("\(favorites.count) SAVED")
                            .font(.system(.caption2, design: .monospaced).weight(.semibold))
                            .tracking(1.4)
                            .foregroundStyle(Guide.muted)
                            .monospacedDigit()
                    }
                    .padding(.top, 2)

                    LazyVGrid(columns: columns, spacing: 22) {
                        ForEach(favorites) { pokemon in
                            FavoriteGridCard(pokemon: pokemon)
                                .contentShape(.rect(cornerRadius: 18, style: .continuous))
                                .onTapGesture {
                                    onSelect?(pokemon)
                                }
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 18)
            .padding(.top, 12)
            .padding(.bottom, 28)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Guide.paper.ignoresSafeArea())
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                PokyBall()
                    .scaleEffect(0.62)
                    .frame(width: 18, height: 18)

                Text("KANTO FIELD GUIDE")
                    .font(.system(.caption2, design: .monospaced).weight(.semibold))
                    .tracking(1.8)
                    .foregroundStyle(Guide.muted)
            }

            Text("Favorites")
                .font(.system(size: 42, weight: .heavy))
                .tracking(-1.6)
                .foregroundStyle(Guide.ink)
                .accessibilityAddTraits(.isHeader)
        }
    }

    private var emptyState: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("No saved entries yet")
                .font(.headline)
                .foregroundStyle(Guide.ink)

            Text("Open any Pokémon in the Pokédex and tap Save to favorites to build your field roster.")
                .font(.subheadline)
                .foregroundStyle(Guide.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Guide.ink.opacity(0.12), lineWidth: 1)
        )
        .padding(.top, 8)
    }
}

#Preview {
    FavoritesView(favorites: Pokemon.all)
}
