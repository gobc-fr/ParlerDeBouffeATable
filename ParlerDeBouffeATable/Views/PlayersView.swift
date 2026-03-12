import SwiftUI

struct PlayersView: View {
    @EnvironmentObject var gameState: GameState
    @State private var newName: String = ""
    @FocusState private var isTextFieldFocused: Bool
    @State private var knownPlayers: [String] = []

    private let storageKey = "knownPlayers"

    private var canStart: Bool {
        gameState.players.count >= 2
    }

    private var suggestedPlayers: [String] {
        knownPlayers.filter { !gameState.players.contains($0) }
    }

    var body: some View {
        VStack(spacing: 0) {
            ChartierSectionHeader(title: "LES CONVIVES")
                .padding(.top, 32)

            // Suggestions from previous games
            if !suggestedPlayers.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(suggestedPlayers, id: \.self) { name in
                            Button {
                                addKnownPlayer(name)
                            } label: {
                                HStack(spacing: 6) {
                                    Text("+")
                                        .font(Chartier.bodyFont(size: 14))
                                    Text(name)
                                        .font(Chartier.bodyFont(size: 15))
                                }
                                .foregroundColor(.wineRed)
                                .padding(.horizontal, 14)
                                .padding(.vertical, 8)
                                .overlay(
                                    Rectangle()
                                        .stroke(Color.wineRed, lineWidth: 1)
                                )
                            }
                        }
                    }
                    .padding(.horizontal, 32)
                }
                .padding(.top, 16)
            }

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
            .padding(.top, 16)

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
                savePlayers()
                gameState.startNewRound()
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 40)
        }
        .onAppear {
            knownPlayers = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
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

    private func addKnownPlayer(_ name: String) {
        guard gameState.players.count < 8, !gameState.players.contains(name) else { return }
        withAnimation {
            gameState.players.append(name)
        }
    }

    private func savePlayers() {
        var known = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
        for player in gameState.players {
            if !known.contains(player) {
                known.append(player)
            }
        }
        UserDefaults.standard.set(known, forKey: storageKey)
        knownPlayers = known
    }
}
