import SwiftUI

struct IllustratedBackgroundView: View {
    let enabled: Bool

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [AppTheme.background, AppTheme.cardWarm],
                startPoint: .top,
                endPoint: .bottom
            )

            if enabled {
                Circle()
                    .fill(Color.white.opacity(0.48))
                    .frame(width: 280, height: 280)
                    .blur(radius: 2)
                    .offset(x: -130, y: -300)

                Circle()
                    .fill(AppTheme.accentSoft.opacity(0.20))
                    .frame(width: 220, height: 220)
                    .blur(radius: 12)
                    .offset(x: 155, y: -230)

                Image("plant_illustration")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 78)
                    .opacity(0.22)
                    .rotationEffect(.degrees(-7))
                    .offset(x: -155, y: 305)

                Image("door_illustration")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 76)
                    .opacity(0.13)
                    .offset(x: 155, y: 270)
            }
        }
        .ignoresSafeArea()
    }
}
