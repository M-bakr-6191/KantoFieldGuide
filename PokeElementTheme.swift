//
//  PokeElementTheme.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI


enum PokeElementTheme: CaseIterable {
    case electric   // Pikachu
    case earth      // Bulbasaur
    case fire       // Charmander
    case water      // Squirtle
    case sound      // Jigglypuff
    case normal     // Eevee
    
    var pokemonID: Int {
        switch self {
        case .electric: return 25
        case .earth:    return 1
        case .fire:     return 4
        case .water:    return 7
        case .sound:    return 39
        case .normal:   return 133
        }
    }
    var formattedNumber: String {
        String(format: "#%03d", pokemonID)
    }
    
    var symbolName: String {
        switch self {
        case .electric: return "bolt.fill"
        case .earth:    return "leaf.fill"
        case .fire:     return "flame.fill"
        case .water:    return "drop.fill"
        case .sound:    return "mic.fill"
        case .normal:   return "sparkles"
        }
    }

    var symbolColor: Color {
        switch self {
        case .electric: return Color(red: 235/255.0, green: 195/255.0, blue: 25/255.0)
        case .earth:    return Color(red: 72/255.0,  green: 155/255.0, blue: 88/255.0)
        case .fire:     return Color(red: 230/255.0, green: 92/255.0,  blue: 52/255.0)
        case .water:    return Color(red: 56/255.0,  green: 148/255.0, blue: 224/255.0)
        case .sound:    return Color(red: 218/255.0, green: 112/255.0, blue: 172/255.0)
        case .normal:   return Color(red: 166/255.0, green: 142/255.0, blue: 112/255.0)
        }
    }

    var backgroundColor: Color {
        switch self {
        case .electric: return Color(red: 229/255.0, green: 234/255.0, blue: 164/255.0)
        case .earth:    return Color(red: 212/255.0, green: 236/255.0, blue: 216/255.0)
        case .fire:     return Color(red: 248/255.0, green: 218/255.0, blue: 204/255.0)
        case .water:    return Color(red: 208/255.0, green: 232/255.0, blue: 248/255.0)
        case .sound:    return Color(red: 246/255.0, green: 216/255.0, blue: 234/255.0)
        case .normal:   return Color(red: 238/255.0, green: 232/255.0, blue: 220/255.0)
        }
    }
    static func theme(for pokemonID: Int) -> PokeElementTheme {
        allCases.first { $0.pokemonID == pokemonID } ?? .electric
    }
}
