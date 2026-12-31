//
//  FeaturedPokemonCard.swift
//  PokyDex
//
//  Created by mohamed on 22/12/2026.
//

import SwiftUI

struct FeaturedPokemonCard: View {
    let pokemon: Pokemon
    var isMainScreen = true;
    private var theme: PokeElementTheme {
        PokeElementTheme.theme(for: pokemon.id)
    }
    private var spriteImage: some View {
        Image(PokeSprites.resource(for: pokemon.id))
            .interpolation(.none)
            .resizable()
            .scaledToFit()
    }
    var body: some View {
        ZStack {
            PokyCardBackground(
                symbolName: theme.symbolName,
                backgroundColor: theme.backgroundColor,
                symbolColor: theme.symbolColor
            )
            if (isMainScreen){
                HStack(){
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 6) {
                            Text("Featured / " + theme.formattedNumber.uppercased())
                                .font(.system(.caption2, design: .monospaced).weight(.semibold))
                                .tracking(1)
                        }
                        
                        
                        Text(pokemon.name)
                            .font(.largeTitle.bold()).tracking(-1.5)
                        
                        Text(pokemon.types.joined(separator: " / "))
                            .font(.subheadline)
                        
                        Label("View entry", systemImage: "arrow.up.right")
                            .labelStyle(.titleAndIcon)
                            .font(.footnote.weight(.semibold))
                            .padding(.horizontal, 12).padding(.vertical, 7)
                            .foregroundStyle(Guide.paper)
                            .background(Guide.ink, in: Capsule())
                            .padding(.top, 9)
                        
                        
                    }
                    .padding(.leading)
                    
                    
                    
                    
                    Spacer(minLength: 8)
                    
                    spriteImage
                        .frame(maxWidth: 138, maxHeight: 150)
                        .padding(.trailing)
                }
                .padding(20)
            }else {
                spriteImage
                    .frame(maxWidth: 150, maxHeight: 164,alignment: .center)

            }
        }
    }
    
}

#Preview {
    FeaturedPokemonCard(pokemon: .pikachu,isMainScreen: false)
}
