//
//  PokyCardBackground.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//
import SwiftUI

struct  PokyCardBackground: View {
    let symbolName: String
    let backgroundColor: Color
    let symbolColor: Color
    let columns: Int
    let rows: Int
    let symbolOpacity: Double

    init(
        symbolName: String,
        backgroundColor: Color = Color(red: 229/255.0, green: 234/255.0, blue: 164/255.0),
        symbolColor: Color = .yellow,
        columns: Int = 8,
        rows: Int = 5,
        symbolOpacity: Double = 0.55
    ) {
        self.symbolName = symbolName
        self.backgroundColor = backgroundColor
        self.symbolColor = symbolColor
        self.columns = columns
        self.rows = rows
        self.symbolOpacity = symbolOpacity
    }

    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(backgroundColor)
            .overlay {
                Canvas { context, size in
                    let cellWidth = size.width / CGFloat(columns)
                    let cellHeight = size.height / CGFloat(rows)
                    let symbolPointSize = min(cellWidth, cellHeight) * 0.55

                    let baseImage = Image(systemName: symbolName)
                    var resolved = context.resolve(baseImage)
                    resolved.shading = .color(symbolColor)

                    context.opacity = symbolOpacity

                    for row in 0..<rows {
                        for col in 0..<columns {
                            let centerX = (CGFloat(col) + 0.5) * cellWidth
                            let centerY = (CGFloat(row) + 0.5) * cellHeight
                            let symbolRect = CGRect(
                                x: centerX - symbolPointSize / 2,
                                y: centerY - symbolPointSize / 2,
                                width: symbolPointSize,
                                height: symbolPointSize
                            )

                            context.draw(resolved, in: symbolRect)
                        }
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .frame(width: 360, height: 200)
    }
}

#Preview {
    PokyCardBackground(
        symbolName: "sparkles",
        backgroundColor: Guide.Eevee,
        symbolColor: Color(red: 166/255.0, green: 142/255.0, blue: 112/255.0)
    )

}


