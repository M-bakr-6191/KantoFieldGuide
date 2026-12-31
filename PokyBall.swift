import SwiftUI

struct PokyBall: View {
    var body: some View {
        ZStack {
            Circle()
                .stroke()
                .frame(width: 30, height: 30)

            Circle()
                .trim(from: 0.5, to: 1.0)
                .fill(.red)
                .frame(width: 27)

            Circle()
                .trim(from: 0, to: 0.5)
                .fill(.white)
                .frame(width: 30)

            Rectangle()
                .frame(width: 30, height: 3)

            Circle()
                .frame(width: 15)

            Circle()
                .fill(.white)
                .frame(width: 10)

            Circle()
                .stroke()
                .frame(width: 7)
        }
    }
}

#Preview {
    PokyBall()
}
