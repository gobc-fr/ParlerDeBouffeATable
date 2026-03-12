import SwiftUI

struct SplashView: View {
    @EnvironmentObject var gameState: GameState
    @State private var titleOpacity: Double = 0
    @State private var subtitleOpacity: Double = 0
    @State private var dividerOpacity: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            VStack(spacing: 6) {
                VStack(spacing: 0) {
                    Text("Parler de")
                        .font(Chartier.mainTitleFont(size: 40))
                        .tracking(2)
                        .foregroundColor(.wineRed)
                    Text("Bouffe")
                        .font(Chartier.mainTitleFont(size: 48))
                        .tracking(3)
                        .foregroundColor(.wineRed)
                }
                .opacity(titleOpacity)

                ChartierDivider()
                    .padding(.horizontal, 60)
                    .opacity(dividerOpacity)
                    .padding(.vertical, 12)

                Text("--- A TABLE ---")
                    .font(Chartier.labelFont(size: 18))
                    .foregroundColor(.fadedInk)
                    .opacity(subtitleOpacity)
            }

            Spacer()
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.6)) {
                titleOpacity = 1
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                dividerOpacity = 1
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.5)) {
                subtitleOpacity = 1
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                gameState.phase = .home
            }
        }
    }
}
