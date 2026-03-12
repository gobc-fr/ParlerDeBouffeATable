import SwiftUI

struct CustomQuestionView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "QUESTION LIBRE")
                .padding(.top, 32)

            Spacer()

            VStack(spacing: 16) {
                VStack(spacing: 4) {
                    ForEach(gameState.devineurs, id: \.self) { devineur in
                        Text(devineur.uppercased())
                            .font(Chartier.titleFont(size: 22))
                            .tracking(2)
                            .foregroundColor(.wineRed)
                    }
                }

                Text("Posez votre question a voix haute a")
                    .font(Chartier.bodyFont(size: 18))
                    .foregroundColor(.fadedInk)
                    .multilineTextAlignment(.center)

                Text(gameState.cible.uppercased())
                    .font(Chartier.titleFont(size: 22))
                    .tracking(2)
                    .foregroundColor(.wineRed)
            }
            .padding(.vertical, 32)
            .padding(.horizontal, 24)
            .chartierCard()
            .padding(.horizontal, 32)

            Spacer()

            StampButton(title: "TOUT LE MONDE EST PRET") {
                gameState.phase = .countdown
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }
}
