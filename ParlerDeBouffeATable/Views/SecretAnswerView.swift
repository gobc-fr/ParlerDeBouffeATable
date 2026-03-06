import SwiftUI

struct SecretAnswerView: View {
    @EnvironmentObject var gameState: GameState
    @FocusState private var isFocused: Bool
    @State private var currentAnswer = ""
    @State private var showingInput = false

    var body: some View {
        ZStack {
            RadialGradient(
                colors: [.clear, .black.opacity(0.08)],
                center: .center,
                startRadius: 100,
                endRadius: 500
            )
            .ignoresSafeArea()

            if showingInput {
                inputView
                    .transition(.opacity)
            } else {
                passPhoneView
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showingInput)
    }

    private var passPhoneView: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "REPONSE SECRETE")
                .padding(.top, 32)

            Spacer()

            VStack(spacing: 16) {
                Text("Passe le telephone a")
                    .font(Chartier.bodyFont(size: 18))
                    .foregroundColor(.fadedInk)

                Text(gameState.currentCible.uppercased())
                    .font(Chartier.titleFont(size: 28))
                    .tracking(2)
                    .foregroundColor(.wineRed)

                if gameState.isMultiCible {
                    Text("\(gameState.currentCibleIndex + 1) / \(gameState.cibles.count)")
                        .font(Chartier.labelFont(size: 15))
                        .foregroundColor(.ruleColor)
                }
            }

            Spacer()

            StampButton(title: "C'EST MOI") {
                showingInput = true
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }

    private var inputView: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "REPONSE SECRETE")
                .padding(.top, 32)

            Spacer()

            Text("Les autres regardent ailleurs.")
                .font(Chartier.labelFont(size: 17))
                .foregroundColor(.fadedInk)
                .padding(.bottom, 24)

            if gameState.currentQuestionHasOptions {
                optionsView
            } else {
                textInputView
            }

            Spacer()

            StampButton(title: "VALIDER", isEnabled: !currentAnswer.trimmingCharacters(in: .whitespaces).isEmpty) {
                gameState.secretAnswers[gameState.currentCible] = currentAnswer
                if gameState.isLastCible {
                    gameState.phase = .guess
                } else {
                    gameState.advanceToNextCible()
                    currentAnswer = ""
                    showingInput = false
                    isFocused = false
                }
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
                    isSelected: currentAnswer == option
                ) {
                    currentAnswer = option
                }
            }
        }
        .padding(.horizontal, 32)
    }

    private var textInputView: some View {
        VStack(spacing: 0) {
            TextField("", text: $currentAnswer, prompt: Text("Ta reponse secrete...")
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
}
