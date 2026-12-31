//
//  BaseStatsSection.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

struct BaseStatsSection: View {
    let pokemon: Pokemon
    let accentColor: Color
    @Binding var isFavorite: Bool
    var onFavoriteTap: () -> Void = {}

    private let maxStat: Double = 150 // or 255 for full base-stat scale

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Base stats")
                    .font(.title3.bold())
                    .foregroundStyle(Guide.ink)
                Spacer()
                Text("MAX \(Int(maxStat))")
                    .font(.system(.caption2, design: .monospaced).weight(.semibold))
                    .foregroundStyle(Guide.muted)
            }

            VStack(spacing: 10) {
                StatBarRow(label: "HP", value: pokemon.hp, maxValue: maxStat, tint: accentColor)
                StatBarRow(label: "Attack", value: pokemon.attack, maxValue: maxStat, tint: accentColor)
                StatBarRow(label: "Defense", value: pokemon.defense, maxValue: maxStat, tint: accentColor)
            }

//            Button {
//                withAnimation(.snappy(duration: 0.25)) {
//                    isFavorite.toggle()
//                }
//            } label: {
//                Label(
//                    isFavorite ? "Saved to favorites" : "Save to favorites",
//                    systemImage: isFavorite ? "heart.fill" : "heart"
//                )
//                .font(.subheadline.weight(.semibold))
//                .frame(maxWidth: .infinity)
//                .padding(.vertical, 14)
//                .foregroundStyle(isFavorite ? Guide.ink : Guide.paper)
//                .background(
//                    isFavorite ? accentColor.opacity(0.22) : Guide.ink,
//                    in: RoundedRectangle(cornerRadius: 16, style: .continuous)
//                )
//                .overlay {
//                    if isFavorite {
//                        RoundedRectangle(cornerRadius: 16, style: .continuous)
//                            .stroke(Guide.ink.opacity(0.25), lineWidth: 1)
//                    }
//                }
//            }
//            .sensoryFeedback(.selection, trigger: isFavorite)
//            .padding(.top, 17)
            FavoriteSaveButton(
                isFavorite: $isFavorite,
                accentColor: accentColor,
                onFavoriteTap: onFavoriteTap
            )
        }
    }
}

private struct StatBarRow: View {
    let label: String
    let value: Int
    let maxValue: Double
    let tint: Color

    private var progress: Double {
        min(max(Double(value) / maxValue, 0), 1)
    }

    var body: some View {
        HStack(spacing: 12) {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(Guide.ink.opacity(0.85))
                .frame(width: 74, alignment: .leading)

            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Guide.ink.opacity(0.1))
                    Capsule()
                        .fill(tint)
                        .frame(width: proxy.size.width * progress)
                }
            }
            .frame(height: 7)

            Text("\(value)")
                .font(.subheadline.weight(.semibold))
                .monospacedDigit()
                .foregroundStyle(Guide.ink)
                .frame(width: 34, alignment: .trailing)
        }
    }
}

#Preview {
    @Previewable @State var isFavorite = false

    BaseStatsSection(
        pokemon: Pokemon.bulbasaur,
        accentColor: PokeElementTheme.earth.symbolColor,
        isFavorite: $isFavorite
    )
}
