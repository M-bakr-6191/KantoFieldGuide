//
//  isFav.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

struct FavoriteSaveButton: View {
    @Binding var isFavorite: Bool
    let accentColor: Color
    var onFavoriteTap: () -> Void = {}
    @State private var catchTrigger = 0


    var body: some View {
        Button {
            let nextState = !isFavorite
            withAnimation(.snappy(duration: 0.80)) {
                isFavorite = nextState
            }
            if nextState {
                catchTrigger += 1
                Task { @MainActor in
                    try? await Task.sleep(for: .seconds(CatchingPokyBall.animationDuration))
                    onFavoriteTap()
                }
            } else {
                onFavoriteTap()
            }
        } label: {
            HStack(spacing: 10) {
                Color.clear
                    .frame(width: 30, height: 24)

                Text(isFavorite ? "Saved to favorites" : "Save to favorites")
                    .font(.subheadline.weight(.semibold))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .foregroundStyle(isFavorite ? Guide.ink : Guide.paper)
            .background(
                isFavorite ? accentColor.opacity(0.22) : Guide.rule,
                in: RoundedRectangle(cornerRadius: 16, style: .continuous)
            )
            .overlay {
                if isFavorite {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(Guide.ink.opacity(0.25), lineWidth: 1)
                }
            }
        }
        .overlay(alignment: .leading) {
            CatchingPokyBall(trigger: catchTrigger)
                .padding(.leading, 26)
        }
        .sensoryFeedback(isFavorite ? .success : .selection, trigger: isFavorite)
    }
}


#Preview {
    @Previewable @State var isFavorite = false

    FavoriteSaveButton(
        isFavorite: $isFavorite,
        accentColor: PokeElementTheme.earth.symbolColor
    )
}
