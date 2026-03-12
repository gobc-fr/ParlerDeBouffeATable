import SwiftUI

enum GamePhase: Equatable {
    case splash
    case home
    case players
    case question
    case countdown
    case customQuestion
}

@MainActor
class GameState: ObservableObject {
    @Published var phase: GamePhase = .splash
    @Published var players: [String] = []
    @Published var cible: String = ""
    @Published var devineurs: [String] = []
    @Published var currentQuestion: Question = Question.all[0]
    @Published var currentCibleIndex: Int = 0
    @Published var isCustomFlow: Bool = false

    var storeManager: StoreManager?

    /// Round-robin index to rotate the cible equally among players
    private var turnIndex: Int = 0

    /// Formatted list of devineurs for question display (e.g. "Colin et Martin")
    var devineursFormatted: String {
        switch devineurs.count {
        case 0: return ""
        case 1: return devineurs[0]
        default:
            let allButLast = devineurs.dropLast().joined(separator: ", ")
            return "\(allButLast) et \(devineurs.last!)"
        }
    }

    private var availableQuestions: [Question] {
        (storeManager?.isUnlocked ?? false) ? Question.all : Question.free
    }

    private var usedQuestionIndices: Set<Int> = []

    func startNewRound() {
        // Round-robin: each player becomes cible in order
        cible = players[turnIndex % players.count]
        turnIndex += 1

        // Everyone else are devineurs
        devineurs = players.filter { $0 != cible }.shuffled()

        let questions = availableQuestions
        if usedQuestionIndices.count >= questions.count {
            usedQuestionIndices.removeAll()
        }
        var index: Int
        repeat {
            index = Int.random(in: 0..<questions.count)
        } while usedQuestionIndices.contains(index)
        usedQuestionIndices.insert(index)
        currentQuestion = questions[index]

        isCustomFlow = false
        currentCibleIndex = 0
        phase = .question
    }

    func startCustomFlow() {
        isCustomFlow = true
        currentCibleIndex = 0
        phase = .customQuestion
    }

    func resetGame() {
        phase = .home
        players = []
        cible = ""
        devineurs = []
        currentCibleIndex = 0
        turnIndex = 0
        usedQuestionIndices.removeAll()
    }
}
