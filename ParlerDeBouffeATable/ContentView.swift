import SwiftUI

struct ContentView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            Color.ivoire
                .ignoresSafeArea()

            switch gameState.phase {
            case .splash:
                SplashView()
                    .transition(.opacity)
            case .home:
                HomeView()
                    .transition(.opacity)
            case .players:
                PlayersView()
                    .transition(.opacity)
            case .question:
                QuestionView()
                    .transition(.opacity)
            case .countdown:
                CountdownView()
                    .transition(.opacity)
            case .customQuestion:
                CustomQuestionView()
                    .transition(.opacity)
            }
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.25), value: gameState.phase)
    }
}
