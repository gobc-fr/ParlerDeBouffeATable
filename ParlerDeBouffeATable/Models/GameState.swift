import SwiftUI

enum GamePhase: Equatable {
    case home
    case players
    case question
    case secretAnswer
    case guess
    case reveal
    case customQuestion
    case liveAnswer
}

@MainActor
class GameState: ObservableObject {
    @Published var phase: GamePhase = .home
    @Published var players: [String] = []
    @Published var devineur: String = ""
    @Published var cibles: [String] = []
    @Published var currentQuestion: Question = Question.all[0]
    @Published var secretAnswers: [String: String] = [:]
    @Published var guessAnswer: String = ""
    @Published var isCustomFlow: Bool = false
    @Published var currentCibleIndex: Int = 0

    var storeManager: StoreManager?

    var currentCible: String {
        guard currentCibleIndex < cibles.count else { return "" }
        return cibles[currentCibleIndex]
    }

    var cible: String {
        cibles.first ?? ""
    }

    var isLastCible: Bool {
        currentCibleIndex >= cibles.count - 1
    }

    var isMultiCible: Bool {
        cibles.count > 1
    }

    var currentQuestionHasOptions: Bool {
        currentQuestion.hasOptions
    }

    var currentQuestionOptions: [String] {
        currentQuestion.options ?? []
    }

    private var availableQuestions: [Question] {
        (storeManager?.isUnlocked ?? false) ? Question.all : Question.free
    }

    private var usedQuestionIndices: Set<Int> = []

    func startNewRound() {
        let previousDevineur = devineur
        var shuffled = players.shuffled()
        if shuffled.count >= 2 && shuffled[0] == previousDevineur {
            shuffled.swapAt(0, 1)
        }
        devineur = shuffled[0]

        let maxCibles = shuffled.count - 1
        let numCibles = Int.random(in: 1...maxCibles)
        cibles = Array(shuffled[1..<(1 + numCibles)])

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

        secretAnswers = [:]
        guessAnswer = ""
        isCustomFlow = false
        currentCibleIndex = 0
        phase = .question
    }

    func advanceToNextCible() {
        currentCibleIndex += 1
    }

    func startCustomFlow() {
        isCustomFlow = true
        currentCibleIndex = 0
        phase = .customQuestion
    }

    func resetGame() {
        phase = .home
        players = []
        devineur = ""
        cibles = []
        secretAnswers = [:]
        guessAnswer = ""
        isCustomFlow = false
        currentCibleIndex = 0
        usedQuestionIndices.removeAll()
    }
}
