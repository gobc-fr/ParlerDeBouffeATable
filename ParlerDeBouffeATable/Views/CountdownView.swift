import SwiftUI
import UIKit

struct CountdownView: View {
    @EnvironmentObject var gameState: GameState
    @State private var countdownValue: Int? = nil
    @State private var showParlez = false
    @State private var showActions = false
    @State private var countdownScale: CGFloat = 1.0

    var body: some View {
        VStack(spacing: 0) {
            if showParlez {
                parlezView
                    .transition(.opacity)
            } else if let value = countdownValue {
                countdownNumberView(value)
                    .transition(.opacity)
            } else {
                readyView
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: countdownValue)
        .animation(.easeInOut(duration: 0.3), value: showParlez)
    }

    private var readyView: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "A VOS MARQUES")
                .padding(.top, 32)

            Spacer()

            VStack(spacing: 20) {
                if !gameState.isCustomFlow {
                    Text(gameState.currentQuestion.formatted(
                        devineurs: gameState.devineursFormatted,
                        cible: gameState.cible
                    ))
                    .font(Chartier.bodyFont(size: 20))
                    .foregroundColor(.darkInk)
                    .multilineTextAlignment(.center)
                    .lineSpacing(6)
                    .padding(.horizontal, 36)

                    ChartierDivider()
                        .padding(.horizontal, 60)
                }

                VStack(spacing: 8) {
                    Text("\(gameState.devineursFormatted) devine\(gameState.devineurs.count > 1 ? "nt" : "")")
                        .font(Chartier.labelFont(size: 16))
                        .foregroundColor(.fadedInk)

                    Text("\(gameState.cible) répond")
                        .font(Chartier.labelFont(size: 16))
                        .foregroundColor(.fadedInk)
                }
            }

            Spacer()

            StampButton(title: "LANCER LE COMPTE A REBOURS") {
                startCountdown()
            }
            .padding(.horizontal, 48)
            .padding(.bottom, 40)
        }
    }

    private func countdownNumberView(_ value: Int) -> some View {
        VStack {
            Spacer()
            Text("\(value)")
                .font(Chartier.mainTitleFont(size: 120))
                .foregroundColor(.wineRed)
                .scaleEffect(countdownScale)
            Spacer()
        }
    }

    private var parlezView: some View {
        VStack(spacing: 0) {
            Spacer()

            Text("PARLEZ !")
                .font(Chartier.mainTitleFont(size: 60))
                .tracking(4)
                .foregroundColor(.stampRed)
                .scaleEffect(countdownScale)

            Spacer()

            if showActions {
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
                .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: showActions)
    }

    private func startCountdown() {
        let impact = UIImpactFeedbackGenerator(style: .heavy)
        countdownValue = 3
        countdownScale = 1.5

        withAnimation(.easeOut(duration: 0.4)) {
            countdownScale = 1.0
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            impact.impactOccurred()
            countdownValue = 2
            countdownScale = 1.5
            withAnimation(.easeOut(duration: 0.4)) {
                countdownScale = 1.0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            impact.impactOccurred()
            countdownValue = 1
            countdownScale = 1.5
            withAnimation(.easeOut(duration: 0.4)) {
                countdownScale = 1.0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            let heavyImpact = UIImpactFeedbackGenerator(style: .heavy)
            heavyImpact.impactOccurred()
            countdownValue = nil
            showParlez = true
            countdownScale = 1.3
            withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                countdownScale = 1.0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 4.5) {
            showActions = true
        }
    }
}
