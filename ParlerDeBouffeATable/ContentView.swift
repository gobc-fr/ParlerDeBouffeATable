import SwiftUI

struct ContentView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            Color.ivoire
                .ignoresSafeArea()

            switch gameState.phase {
            case .home:
                HomeView()
                    .transition(.opacity)
            case .players:
                PlayersView()
                    .transition(.opacity)
            case .question:
                QuestionView()
                    .transition(.opacity)
            case .secretAnswer:
                SecretAnswerView()
                    .transition(.opacity)
            case .guess:
                GuessView()
                    .transition(.opacity)
            case .customQuestion:
                CustomQuestionView()
                    .transition(.opacity)
            case .liveAnswer:
                LiveAnswerView()
                    .transition(.opacity)
            case .reveal:
                RevealView()
                    .transition(.opacity)
            }
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.25), value: gameState.phase)
    }
}
