//
//  FavoriteGridCard.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

struct FavoriteGridCard: View {
    let pokemon: Pokemon

    private var theme: PokeElementTheme {
        PokeElementTheme.theme(for: pokemon.id)
    }

    private var formattedDexNumber: String {
        String(format: "#%03d", pokemon.id)
    }

    private var formattedTypes: String {
        pokemon.types.joined(separator: " / ")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack {
                theme.backgroundColor

                BlueprintGridOverlay(
                    lineColor: Guide.ink.opacity(0.08),
                    crosshairColor: Guide.ink.opacity(0.35)
                )

                Image(PokeSprites.resource(for: pokemon.id))
                    .interpolation(.none)
                    .resizable()
                    .scaledToFit()
                    .padding(14)
            }
            .frame(height: 132)
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(Guide.ink.opacity(0.08), lineWidth: 1)
            )

            VStack(alignment: .leading, spacing: 2) {
                Text(formattedDexNumber)
                    .font(.system(.caption, design: .monospaced).weight(.medium))
                    .tracking(1.2)
                    .foregroundStyle(Guide.muted)
                    .monospacedDigit()

                Text(pokemon.name)
                    .font(.title3.weight(.bold))
                    .tracking(-0.5)
                    .foregroundStyle(Guide.ink)
                    .lineLimit(1)

                Text(formattedTypes)
                    .font(.footnote)
                    .foregroundStyle(Guide.muted)
                    .lineLimit(1)
            }
            .padding(.horizontal, 2)
        }
    }
}

#Preview {
    FavoriteGridCard(pokemon: Pokemon.all[0])
}
