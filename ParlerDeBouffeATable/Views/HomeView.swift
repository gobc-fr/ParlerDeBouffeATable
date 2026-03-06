import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gameState: GameState

    private let sampleQuestions = [
        "Quel plat te fait voyager sans quitter ta chaise ?",
        "Ta madeleine de Proust culinaire ?",
        "Le plat que tu commanderais comme dernier repas ?"
    ]

    @State private var displayedQuestion: String = ""

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Decorative border frame
                Rectangle()
                    .stroke(Color.wineRed, lineWidth: 4)
                    .padding(12)

                VStack(spacing: 0) {
                    Spacer()

                    // Title
                    VStack(spacing: 6) {
                        VStack(spacing: 0) {
                            Text("PARLER DE")
                                .font(Chartier.titleFont(size: 36))
                                .tracking(2)
                                .foregroundColor(.wineRed)
                                .minimumScaleFactor(0.7)
                                .lineLimit(1)
                            Text("BOUFFE")
                                .font(Chartier.titleFont(size: 42))
                                .tracking(3)
                                .foregroundColor(.wineRed)
                                .minimumScaleFactor(0.7)
                                .lineLimit(1)
                        }
                        .padding(.horizontal, 24)

                        Text("--- A TABLE ---")
                            .font(Chartier.labelFont(size: 18))
                            .foregroundColor(.fadedInk)

                        Text("Depuis ce soir")
                            .font(Chartier.labelFont(size: 13))
                            .foregroundColor(.ruleColor)
                            .padding(.top, 4)
                    }

                    ChartierDivider(ornament: nil)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 24)

                    // Sample question
                    Text(displayedQuestion)
                        .font(Chartier.bodyFont(size: 20))
                        .foregroundColor(.darkInk)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 44)
                        .frame(minHeight: 80)

                    ChartierDivider(ornament: nil)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 24)

                    Spacer()

                    // CTA
                    StampButton(title: "COMMENCER") {
                        gameState.phase = .players
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 40)
                }
            }
        }
        .onAppear {
            displayedQuestion = sampleQuestions.randomElement() ?? sampleQuestions[0]
        }
    }
}
