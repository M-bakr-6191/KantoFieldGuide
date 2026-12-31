//
//  PokiInfo.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

struct PokiInfo: View {
    
    var pokemon: Pokemon
    var onFavoriteTap: () -> Void = {}
    @AppStorage("favoritePokemonIDs") private var favoritePokemonIDs = ""

    private var isFavorite: Binding<Bool> {
        Binding(
            get: { FavoritePokemonIDs.parse(favoritePokemonIDs).contains(pokemon.id) },
            set: { isFavorite in
                var favoriteIDs = FavoritePokemonIDs.parse(favoritePokemonIDs)
                if isFavorite {
                    favoriteIDs.insert(pokemon.id)
                } else {
                    favoriteIDs.remove(pokemon.id)
                }
                favoritePokemonIDs = FavoritePokemonIDs.store(favoriteIDs)
            }
        )
    }

    private var theme: PokeElementTheme {
        PokeElementTheme.theme(for: pokemon.id)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                FeaturedPokemonCard(pokemon: pokemon, isMainScreen: false)
                    .frame(height: 245)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 4)

                Text("KANTO / \(theme.formattedNumber)")
                    .font(.system(.caption2, design: .monospaced).weight(.semibold))
                    .tracking(1.6)
                    .foregroundStyle(Guide.muted)
                    .padding(.top, 2)

                Text(pokemon.name)
                    .font(.system(size: 40, weight: .bold))
                    .tracking(-1.4)
                    .foregroundStyle(Guide.ink)
                    .accessibilityAddTraits(.isHeader)

                HStack(spacing: 8) {
                    ForEach(pokemon.types, id: \.self) { type in
                        Text(type)
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(Guide.ink)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(Guide.ink.opacity(0.08), in: Capsule())
                    }
                }
                .padding(.bottom, 4)

                Divider()
                    .overlay(Guide.ink.opacity(0.12))

                HStack(alignment: .top, spacing: 0) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("HEIGHT")
                            .font(.system(.caption2, design: .monospaced).weight(.semibold))
                            .tracking(1.4)
                            .foregroundStyle(Guide.muted)
                        Text("0.4 m")
                            .font(.title2.weight(.semibold))
                            .monospacedDigit()
                            .foregroundStyle(Guide.ink)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Rectangle()
                        .fill(Guide.ink.opacity(0.12))
                        .frame(width: 1, height: 52)
                        .padding(.horizontal, 16)

                    VStack(alignment: .leading, spacing: 6) {
                        Text("WEIGHT")
                            .font(.system(.caption2, design: .monospaced).weight(.semibold))
                            .tracking(1.4)
                            .foregroundStyle(Guide.muted)
                        Text("6.0 kg")
                            .font(.title2.weight(.semibold))
                            .monospacedDigit()
                            .foregroundStyle(Guide.ink)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.vertical, 6)

                Divider()
                    .overlay(Guide.ink.opacity(0.12))

                BaseStatsSection(
                    pokemon: pokemon,
                    accentColor: theme.symbolColor,
                    isFavorite: isFavorite,
                    onFavoriteTap: onFavoriteTap
                )
                .padding(.top, 2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 18)
            .padding(.bottom, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Guide.paper.ignoresSafeArea())
        .navigationTitle("Field entry")
        .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview {
    PokiInfo(pokemon: .pikachu)
}
