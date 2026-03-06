import SwiftUI

struct LiveAnswerView: View {
    @EnvironmentObject var gameState: GameState
    @FocusState private var isFocused: Bool
    @State private var currentAnswer = ""
    @State private var showingInput = false
    @State private var isDevineurTurn = false

    private var currentName: String {
        isDevineurTurn ? gameState.devineur : gameState.currentCible
    }

    var body: some View {
        ZStack {
            if showingInput {
                inputView
                    .transition(.opacity)
            } else {
                passPhoneView
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: showingInput)
        .animation(.easeInOut(duration: 0.2), value: isDevineurTurn)
    }

    private var passPhoneView: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "REPONSE EN DIRECT")
                .padding(.top, 32)

            Spacer()

            VStack(spacing: 16) {
                Text("Passe le telephone a")
                    .font(Chartier.bodyFont(size: 18))
                    .foregroundColor(.fadedInk)

                Text(currentName.uppercased())
                    .font(Chartier.titleFont(size: 28))
                    .tracking(2)
                    .foregroundColor(.wineRed)

                if !isDevineurTurn && gameState.isMultiCible {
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
            ChartierSectionHeader(title: isDevineurTurn ? "TA REPONSE" : "REPONSE EN DIRECT")
                .padding(.top, 32)

            Spacer()

            Text("\(currentName), entre ta reponse :")
                .font(Chartier.bodyFont(size: 18))
                .foregroundColor(.fadedInk)
                .padding(.bottom, 24)

            VStack(spacing: 0) {
                TextField("", text: $currentAnswer, prompt: Text("Ta reponse...")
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

            Spacer()

            StampButton(title: "VALIDER", isEnabled: !currentAnswer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty) {
                if isDevineurTurn {
                    gameState.guessAnswer = currentAnswer
                    gameState.phase = .reveal
                } else {
                    gameState.secretAnswers[gameState.currentCible] = currentAnswer
                    if gameState.isLastCible {
                        isDevineurTurn = true
                        currentAnswer = ""
                        showingInput = false
                        isFocused = false
                    } else {
                        gameState.advanceToNextCible()
                        currentAnswer = ""
                        showingInput = false
                        isFocused = false
                    }
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }
}
