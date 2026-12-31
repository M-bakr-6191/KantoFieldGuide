//
//  CatchingPokyBall.swift
//  fPokeyDex
//
//  Created by mohamed on 30/12/2026.
//



import SwiftUI

private struct PokyMotionValues {
    var offsetX: CGFloat = 0
    var offsetY: CGFloat = 0
    var scaleX: CGFloat = 1
    var scaleY: CGFloat = 1
    var flashOpacity: Double = 0
    var burstScale: CGFloat = 0.2
    var burstOpacity: Double = 0
    var burstOffsetY: CGFloat = 0
}

struct CatchingPokyBall: View {
    static let animationDuration: TimeInterval = 1.47

    let trigger: Int

    var body: some View {
        KeyframeAnimator(initialValue: PokyMotionValues(), trigger: trigger) { values in
            ZStack {
                burstStars(values: values)

                PokyBall()
                    .overlay {
                        Circle()
                            .fill(.white)
                            .opacity(values.flashOpacity)
                            .allowsHitTesting(false)
                    }
                    .scaleEffect(x: values.scaleX, y: values.scaleY, anchor: .bottom)
                    .offset(x: values.offsetX, y: values.offsetY)
            }
            .frame(width: 44, height: 44)
        } keyframes: { _ in
            // 1. Jump on Y + squash/stretch (reaches above the button box)
            KeyframeTrack(\.offsetY) {
                CubicKeyframe(0, duration: 0.06)
                CubicKeyframe(-26, duration: 0.16)
                CubicKeyframe(0, duration: 0.14)
                CubicKeyframe(0, duration: 0.16)
                CubicKeyframe(0, duration: 0.44)
            }
            KeyframeTrack(\.scaleX) {
                CubicKeyframe(1.18, duration: 0.06)
                CubicKeyframe(0.92, duration: 0.16)
                CubicKeyframe(1.14, duration: 0.14)
                CubicKeyframe(1.0, duration: 0.10)
            }
            KeyframeTrack(\.scaleY) {
                CubicKeyframe(0.84, duration: 0.06)
                CubicKeyframe(1.10, duration: 0.16)
                CubicKeyframe(0.88, duration: 0.14)
                CubicKeyframe(1.0, duration: 0.10)
            }

            // 2. Stay, then vibrate along X
            KeyframeTrack(\.offsetX) {
                LinearKeyframe(0, duration: 0.52)
                LinearKeyframe(-5, duration: 0.05)
                LinearKeyframe(5, duration: 0.05)
                LinearKeyframe(-4.5, duration: 0.05)
                LinearKeyframe(4.5, duration: 0.05)
                LinearKeyframe(-3, duration: 0.05)
                LinearKeyframe(3, duration: 0.05)
                LinearKeyframe(-1.5, duration: 0.05)
                LinearKeyframe(0, duration: 0.06)
            }

            // 3. Brief white capture flash
            KeyframeTrack(\.flashOpacity) {
                LinearKeyframe(0, duration: 0.93)
                LinearKeyframe(0.95, duration: 0.05)
                LinearKeyframe(0, duration: 0.18)
            }

            // 4. Three-star burst
            KeyframeTrack(\.burstOpacity) {
                LinearKeyframe(0, duration: 0.95)
                LinearKeyframe(1, duration: 0.06)
                LinearKeyframe(1, duration: 0.22)
                LinearKeyframe(0, duration: 0.24)
            }
            KeyframeTrack(\.burstScale) {
                CubicKeyframe(0.2, duration: 0.95)
                CubicKeyframe(1.18, duration: 0.18)
                CubicKeyframe(1.0, duration: 0.34)
            }
            KeyframeTrack(\.burstOffsetY) {
                CubicKeyframe(2, duration: 0.95)
                CubicKeyframe(-7, duration: 0.32)
                CubicKeyframe(-10, duration: 0.20)
            }
        }
        .allowsHitTesting(false)
    }

    @ViewBuilder
    private func burstStars(values: PokyMotionValues) -> some View {
        ZStack {
            starGlyph(size: 7)
                .offset(x: -17, y: -11)
                .rotationEffect(.degrees(-18))

            starGlyph(size: 9)
                .offset(x: 0, y: -20)

            starGlyph(size: 7)
                .offset(x: 17, y: -11)
                .rotationEffect(.degrees(18))
        }
        .foregroundStyle(Guide.ink)
        .scaleEffect(values.burstScale)
        .offset(y: values.burstOffsetY)
        .opacity(values.burstOpacity)
    }

    private func starGlyph(size: CGFloat) -> some View {
        Image(systemName: "sparkle")
            .font(.system(size: size, weight: .bold))
    }
}


#Preview {
    CatchingPokyBall(trigger: 0)
}
