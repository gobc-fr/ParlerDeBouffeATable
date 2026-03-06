import SwiftUI
import UIKit

struct RevealView: View {
    @EnvironmentObject var gameState: GameState
    @State private var visibleCards: Set<Int> = []

    private var totalCards: Int {
        gameState.cibles.count + 1
    }

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "LE VERDICT")
                .padding(.top, 32)

            ScrollView {
                VStack(spacing: 16) {
                    // Devineur's answer/guess
                    answerCard(
                        name: gameState.devineur,
                        label: gameState.isCustomFlow ? "a repondu" : "a devine",
                        answer: gameState.guessAnswer
                    )
                    .opacity(visibleCards.contains(0) ? 1 : 0)
                    .offset(y: visibleCards.contains(0) ? 0 : 20)

                    // Each cible's answer
                    ForEach(Array(gameState.cibles.enumerated()), id: \.offset) { index, cible in
                        answerCard(
                            name: cible,
                            label: "a repondu",
                            answer: gameState.secretAnswers[cible] ?? ""
                        )
                        .opacity(visibleCards.contains(index + 1) ? 1 : 0)
                        .offset(y: visibleCards.contains(index + 1) ? 0 : 20)
                    }
                }
                .padding(.horizontal, 32)
                .padding(.top, 16)
                .padding(.bottom, 24)
            }

            VStack(spacing: 16) {
                StampButton(title: "QUESTION SUIVANTE") {
                    gameState.startNewRound()
                }

                GhostButton(title: "Fin de la partie") {
                    gameState.resetGame()
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
        .onAppear {
            for i in 0..<totalCards {
                withAnimation(.easeOut(duration: 0.4).delay(Double(i) * 0.15)) {
                    visibleCards.insert(i)
                }
            }
        }
        .onDisappear {
            visibleCards.removeAll()
        }
    }

    private func answerCard(name: String, label: String, answer: String) -> some View {
        VStack(spacing: 8) {
            Text(name.uppercased())
                .font(Chartier.titleFont(size: 13))
                .tracking(2)
                .foregroundColor(.wineRed)

            ChartierDivider()
                .padding(.horizontal, 16)

            Text(answer)
                .font(Chartier.boldFont(size: 24))
                .foregroundColor(.darkInk)
                .multilineTextAlignment(.center)
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .padding(.horizontal, 16)
        .chartierCard()
    }
}
