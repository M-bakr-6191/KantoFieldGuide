import SwiftUI
enum Guide {
    static let paper = Color(red: 0.984, green: 0.976, blue: 0.945)
    static let ink = Color(red: 0.137, green: 0.192, blue: 0.157)
    static let muted = Color(red: 0.341, green: 0.380, blue: 0.341)
    static let rule = Color(red: 0.835, green: 0.839, blue: 0.788)
    static let red = Color(red: 0.733, green: 0.251, blue: 0.196)
    static let Eevee = Color(red: 238/255.0, green: 232/255.0, blue: 220/255.0)
}
enum FavoritePokemonIDs {
    static func parse(_ storage: String) -> Set<Int> {
        Set(storage.split(separator: ",").compactMap { Int($0) })
    }

    static func store(_ ids: Set<Int>) -> String {
        ids.sorted().map(String.init).joined(separator: ",")
    }
}

struct Pokemon: Identifiable, Hashable {
    let id: Int
    let name: String
    let types: [String]
    let height: String
    let weight: String
    let hp: Int
    let attack: Int
    let defense: Int

    var number: String { String(format: "#%03d", id) }
    var paper: Color {
        switch id {
        case 1: return Color(red: 215/255.0, green: 233/255.0, blue: 199/255.0)
        case 4: return Color(red: 247/255.0, green: 212/255.0, blue: 184/255.0)
        case 7: return Color(red: 203/255.0, green: 229/255.0, blue: 230/255.0)
        case 25: return Color(red: 229/255.0, green: 234/255.0, blue: 164/255.0)
        case 39: return Color(red: 240/255.0, green: 212/255.0, blue: 220/255.0)
        case 133: return Color(red: 229/255.0, green: 218/255.0, blue: 199/255.0)
        default: return Guide.paper
        }
    }

    static let bulbasaur = Pokemon(id: 1, name: "Bulbasaur", types: ["Grass","Poison"],
        height: "0.7 m", weight: "6.9 kg", hp: 45, attack: 49, defense: 49)
    static let charmander = Pokemon(id: 4, name: "Charmander", types: ["Fire"],
        height: "0.6 m", weight: "8.5 kg", hp: 39, attack: 52, defense: 43)
    static let squirtle = Pokemon(id: 7, name: "Squirtle", types: ["Water"],
        height: "0.5 m", weight: "9.0 kg", hp: 44, attack: 48, defense: 65)
    static let pikachu = Pokemon(id: 25, name: "Pikachu", types: ["Electric"],
        height: "0.4 m", weight: "6.0 kg", hp: 35, attack: 55, defense: 40)
    static let jigglypuff = Pokemon(id: 39, name: "Jigglypuff", types: ["Normal","Fairy"],
        height: "0.5 m", weight: "5.5 kg", hp: 115, attack: 45, defense: 20)
    static let eevee = Pokemon(id: 133, name: "Eevee", types: ["Normal"],
        height: "0.3 m", weight: "6.5 kg", hp: 55, attack: 55, defense: 50)
    static let all = [bulbasaur, charmander, squirtle, pikachu, jigglypuff, eevee]
}
