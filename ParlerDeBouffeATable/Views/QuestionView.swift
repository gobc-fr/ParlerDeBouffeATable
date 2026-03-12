import SwiftUI

struct QuestionView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "LA QUESTION DU SOIR")
                .padding(.top, 32)

            // Player roles
            VStack(spacing: 12) {
                VStack(spacing: 6) {
                    ForEach(gameState.devineurs, id: \.self) { devineur in
                        PlayerTag(name: "DEVINEUR  \(devineur)")
                    }
                }

                ChartierDivider()
                    .padding(.horizontal, 60)

                PlayerTag(name: "CIBLE  \(gameState.cible)")
            }
            .padding(.top, 24)

            Spacer()

            // Question text
            Text(gameState.currentQuestion.formatted(
                devineurs: gameState.devineursFormatted,
                cible: gameState.cible
            ))
            .font(Chartier.bodyFont(size: 22))
            .foregroundColor(.darkInk)
            .multilineTextAlignment(.center)
            .lineSpacing(8)
            .padding(.horizontal, 36)
            .padding(.vertical, 32)

            Spacer()

            // Actions
            VStack(spacing: 16) {
                StampButton(title: "TOUT LE MONDE EST PRET") {
                    gameState.phase = .countdown
                }

                GhostButton(title: "Je pose ma propre question") {
                    gameState.startCustomFlow()
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }
}
