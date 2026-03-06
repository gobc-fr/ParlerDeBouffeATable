import SwiftUI

struct CustomQuestionView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "QUESTION LIBRE")
                .padding(.top, 32)

            Spacer()

            VStack(spacing: 16) {
                Text(gameState.devineur.uppercased())
                    .font(Chartier.titleFont(size: 22))
                    .tracking(2)
                    .foregroundColor(.wineRed)

                Text("Pose ta question a voix haute a")
                    .font(Chartier.bodyFont(size: 18))
                    .foregroundColor(.fadedInk)
                    .multilineTextAlignment(.center)

                VStack(spacing: 6) {
                    ForEach(gameState.cibles, id: \.self) { cible in
                        Text(cible.uppercased())
                            .font(Chartier.titleFont(size: 22))
                            .tracking(2)
                            .foregroundColor(.wineRed)
                    }
                }
            }
            .padding(.vertical, 32)
            .padding(.horizontal, 24)
            .chartierCard()
            .padding(.horizontal, 32)

            Spacer()

            StampButton(title: "TOUT LE MONDE EST PRET") {
                gameState.phase = .liveAnswer
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }
}
