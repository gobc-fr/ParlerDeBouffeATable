import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gameState: GameState
    @EnvironmentObject var storeManager: StoreManager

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
                            Text("Parler de")
                                .font(Chartier.mainTitleFont(size: 36))
                                .tracking(2)
                                .foregroundColor(.wineRed)
                                .minimumScaleFactor(0.7)
                                .lineLimit(1)
                            Text("Bouffe")
                                .font(Chartier.mainTitleFont(size: 42))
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
                            .onTapGesture(count: 5) {
                                storeManager.isUnlocked.toggle()
                            }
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

                    // Question count & unlock
                    questionCountSection
                        .padding(.horizontal, 32)
                        .padding(.bottom, 20)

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

    private var questionCountSection: some View {
        VStack(spacing: 12) {
            if storeManager.isUnlocked {
                Text("\(Question.all.count) QUESTIONS DEBLOQUEES")
                    .font(Chartier.titleFont(size: 12))
                    .tracking(2)
                    .foregroundColor(.fadedInk)
            } else {
                Text("\(Question.freeCount) QUESTIONS GRATUITES")
                    .font(Chartier.titleFont(size: 12))
                    .tracking(2)
                    .foregroundColor(.fadedInk)

                Button {
                    Task { await storeManager.purchase() }
                } label: {
                    HStack(spacing: 8) {
                        Text("DEBLOQUER \(Question.all.count) QUESTIONS")
                            .font(Chartier.titleFont(size: 13))
                            .tracking(1)
                        Text(storeManager.product?.displayPrice ?? "2,00 €")
                            .font(Chartier.boldFont(size: 15))
                    }
                    .foregroundColor(.wineRed)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .overlay(
                        Rectangle()
                            .stroke(Color.wineRed, lineWidth: 1.5)
                    )
                }
                .disabled(storeManager.isPurchasing)
                .opacity(storeManager.isPurchasing ? 0.5 : 1)

                GhostButton(title: "Restaurer les achats") {
                    Task { await storeManager.restorePurchases() }
                }
            }
        }
    }
}
