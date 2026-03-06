import SwiftUI

@main
struct ParlerDeBouffeATableApp: App {
    @StateObject private var gameState = GameState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(gameState)
                .preferredColorScheme(.light)
        }
    }
}
