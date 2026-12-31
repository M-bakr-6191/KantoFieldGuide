//
//  Pokédex.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

enum PokeSprites {
    static func resource(for id: Int) -> ImageResource {
        switch id {
        case 1: .sprite1
        case 4: .sprite4
        case 7: .sprite7
        case 25: .sprite25
        case 39: .sprite39
        case 133: .sprite133
        default: .sprite25
        }
    }
}

struct Pokédex: View {
    @State var pokemonies: [Pokemon] = Pokemon.all
    var onFavoriteTap: () -> Void = {}
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(alignment: .leading){
                    HStack {
                        PokyBall()
                        Text("Kanto field guide".uppercased())
                            .foregroundStyle(Guide.muted)
                            .font(.system(.caption2, design: .monospaced).weight(.semibold))
                            .tracking(1)
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    Text("Pokédex")
                        .font(.system(.largeTitle, design: .default).weight(.heavy))
                        .tracking(-1)
                        .padding(.horizontal)
                }
                
                NavigationLink {
                    PokiInfo(pokemon: .pikachu, onFavoriteTap: onFavoriteTap)
                } label: {
                    FeaturedPokemonCard(pokemon: .pikachu)
                }
                .buttonStyle(.plain)
                HStack {
                    Text("All Pokémon")
                        .font(.system(size: 28, weight: .bold))
                        .tracking(-0.5)
                    Spacer()
                    Text("\(pokemonies.count) Entiers")
                        .font(.system(size: 13, weight: .semibold, design: .monospaced))
                        .tracking(1.2)
                        .foregroundStyle(.gray)
                }
                .padding(.horizontal)
                PokeyRow(pokemonies: $pokemonies, onFavoriteTap: onFavoriteTap)
                
                
                
                
            }
            .background(Guide.paper)
        }
    }
}
#Preview {
    Pokédex()
}
