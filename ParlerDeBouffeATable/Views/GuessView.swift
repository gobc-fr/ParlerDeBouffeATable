import SwiftUI

struct GuessView: View {
    @EnvironmentObject var gameState: GameState
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "A TON AVIS...")
                .padding(.top, 32)

            Spacer()

            Text("\(gameState.devineur), a toi !")
                .font(Chartier.titleFont(size: 18))
                .tracking(1)
                .foregroundColor(.wineRed)
                .padding(.bottom, 16)

            // Question reminder
            Text(gameState.currentQuestion.formatted(
                devineur: gameState.devineur,
                cible: gameState.cible
            ))
            .font(Chartier.labelFont(size: 16))
            .foregroundColor(.fadedInk)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 40)
            .padding(.bottom, 24)

            if gameState.currentQuestionHasOptions {
                optionsView
            } else {
                textInputView
            }

            Spacer()

            StampButton(title: "REVELER", isEnabled: canReveal) {
                gameState.phase = .reveal
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }

    private var optionsView: some View {
        VStack(spacing: 12) {
            ForEach(gameState.currentQuestionOptions, id: \.self) { option in
                OptionButton(
                    title: option,
                    isSelected: gameState.guessAnswer == option
                ) {
                    gameState.guessAnswer = option
                }
            }
        }
        .padding(.horizontal, 32)
    }

    private var textInputView: some View {
        VStack(spacing: 0) {
            TextField("", text: $gameState.guessAnswer, prompt: Text("Ta devinette...")
                .foregroundColor(.ruleColor))
                .focused($isFocused)
                .font(Chartier.bodyFont(size: 20))
                .foregroundColor(.darkInk)
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(.ruleColor),
                    alignment: .bottom
                )
        }
        .padding(16)
        .chartierCard()
        .padding(.horizontal, 32)
        .onAppear { isFocused = true }
    }

    private var canReveal: Bool {
        !gameState.guessAnswer.trimmingCharacters(in: .whitespaces).isEmpty
    }
}
