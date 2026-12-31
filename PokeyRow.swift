import SwiftUI

struct PokeyRow: View {
    @Binding
    var pokemonies: [Pokemon]
    var onFavoriteTap: () -> Void = {}

    private func sprite(for pokemon: Pokemon) -> ImageResource {
        switch pokemon.id {
        case 1: .sprite1
        case 4: .sprite4
        case 7: .sprite7
        case 25: .sprite25
        case 39: .sprite39
        case 133: .sprite133
        default: .sprite25
        }
    }

    var body: some View {
        ForEach($pokemonies, id: \.id) { $pokemony in
            let theme = PokeElementTheme.theme(for: pokemony.id)


            VStack(spacing: 6) {
                NavigationLink {
                    PokiInfo(pokemon: pokemony, onFavoriteTap: onFavoriteTap)
                } label: {
                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(theme.backgroundColor)
                                .frame(width: 60, height: 60)
                            Image(sprite(for: pokemony))
                                .interpolation(.none)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 52, height: 52)
                        }
                        .padding(.leading)

                        VStack(alignment: .leading) {
                            Text(theme.formattedNumber)
                                .font(.system(size: 13, weight: .medium, design: .monospaced))
                                .tracking(2.2)
                                .foregroundStyle(.secondary)

                            Text(pokemony.name)
                                .font(.system(size: 24, weight: .bold, design: .default))
                                .tracking(-0.4)
                                .foregroundStyle(.primary)

                            Text(pokemony.types.joined(separator: " / "))
                                .font(.system(size: 15, weight: .regular, design: .default))
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal)

                        Spacer()

                        Image(systemName: theme.symbolName)
                            .foregroundStyle(theme.symbolColor)
                            .padding(.trailing, 4)

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.gray)
                            .padding(.trailing)
                    }
                   
                    .contentShape(Rectangle())
                }
                .buttonStyle(.glass)
                .padding(.horizontal)
                
                

              
            }
        }
    }
}
#Preview {
    PokeyRow(pokemonies: .constant(Pokemon.all))
}
