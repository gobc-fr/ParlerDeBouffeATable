import SwiftUI

struct PlayersView: View {
    @EnvironmentObject var gameState: GameState
    @State private var newName: String = ""
    @FocusState private var isTextFieldFocused: Bool

    private var canStart: Bool {
        gameState.players.count >= 2
    }

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "LES CONVIVES")
                .padding(.top, 32)

            // Input field
            HStack(spacing: 0) {
                TextField("", text: $newName, prompt: Text("Prenom...")
                    .foregroundColor(.ruleColor))
                    .focused($isTextFieldFocused)
                    .font(Chartier.bodyFont(size: 18))
                    .foregroundColor(.darkInk)
                    .textInputAutocapitalization(.words)
                    .submitLabel(.done)
                    .onSubmit { addPlayer() }

                Button {
                    addPlayer()
                } label: {
                    Text("+")
                        .font(Chartier.titleFont(size: 22))
                        .foregroundColor(canAddPlayer ? .wineRed : .ruleColor)
                }
                .disabled(!canAddPlayer)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.ruleColor),
                alignment: .bottom
            )
            .padding(.horizontal, 32)
            .padding(.top, 24)

            Text("\(gameState.players.count)/8 convives")
                .font(Chartier.labelFont(size: 13))
                .foregroundColor(.ruleColor)
                .padding(.top, 8)

            // Player list
            ScrollView {
                VStack(spacing: 0) {
                    ForEach(gameState.players, id: \.self) { player in
                        HStack(spacing: 0) {
                            Text(player.uppercased())
                                .font(Chartier.bodyFont(size: 17))
                                .tracking(1)
                                .foregroundColor(.darkInk)

                            Spacer()

                            Button {
                                withAnimation {
                                    gameState.players.removeAll { $0 == player }
                                }
                            } label: {
                                Text("x")
                                    .font(Chartier.bodyFont(size: 16))
                                    .foregroundColor(.ruleColor)
                            }
                        }
                        .padding(.horizontal, 32)
                        .padding(.vertical, 14)

                        ChartierDivider()
                            .padding(.horizontal, 32)
                    }
                }
            }
            .padding(.top, 16)

            Spacer()

            // Start button
            StampButton(title: "A TABLE", isEnabled: canStart) {
                gameState.startNewRound()
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
    }

    private var canAddPlayer: Bool {
        let trimmed = newName.trimmingCharacters(in: .whitespaces)
        return !trimmed.isEmpty && gameState.players.count < 8 && !gameState.players.contains(trimmed)
    }

    private func addPlayer() {
        let trimmed = newName.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty, gameState.players.count < 8, !gameState.players.contains(trimmed) else { return }
        withAnimation {
            gameState.players.append(trimmed)
        }
        newName = ""
        isTextFieldFocused = true
    }
}
