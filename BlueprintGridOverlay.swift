//
//  BlueprintGridOverlay.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//

import SwiftUI

struct BlueprintGridOverlay: View {
    let lineColor: Color
    let crosshairColor: Color
    var spacing: CGFloat = 18

    var body: some View {
        Canvas { context, size in
            var x: CGFloat = 0
            while x <= size.width {
                var path = Path()
                path.move(to: CGPoint(x: x, y: 0))
                path.addLine(to: CGPoint(x: x, y: size.height))
                context.stroke(path, with: .color(lineColor), lineWidth: 0.75)
                x += spacing
            }

            var y: CGFloat = 0
            while y <= size.height {
                var path = Path()
                path.move(to: CGPoint(x: 0, y: y))
                path.addLine(to: CGPoint(x: size.width, y: y))
                context.stroke(path, with: .color(lineColor), lineWidth: 0.75)
                y += spacing
            }
        }
        .overlay {
            let inset: CGFloat = 12
            let arm: CGFloat = 4
            ZStack {
                crosshair(arm: arm).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading).padding(inset)
                crosshair(arm: arm).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing).padding(inset)
                crosshair(arm: arm).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading).padding(inset)
                crosshair(arm: arm).frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing).padding(inset)
            }
        }
        .allowsHitTesting(false)
    }

    private func crosshair(arm: CGFloat) -> some View {
        ZStack {
            Rectangle().fill(crosshairColor).frame(width: arm * 2, height: 1)
            Rectangle().fill(crosshairColor).frame(width: 1, height: arm * 2)
        }
    }
}


#Preview {
    BlueprintGridOverlay(lineColor: .blue.opacity(0.25), crosshairColor: .cyan)
}
