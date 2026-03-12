# Parler de Bouffe à Table ! - Changelog

## v1.0 - App initiale (2026-03-06)

### Structure du projet
- Projet Xcode (iOS 16+, Xcode 15+, Swift/SwiftUI pur, zéro dépendance)
- Architecture : GameState (ObservableObject) + 6 vues + banque de questions

### Fichiers créés
- `ParlerDeBouffeATable/ParlerDeBouffeATableApp.swift` — Point d'entrée, dark mode forcé
- `ParlerDeBouffeATable/ContentView.swift` — Router de vues basé sur GamePhase avec animations
- `ParlerDeBouffeATable/Models/GameState.swift` — État du jeu (phase, joueurs, devineur/cible, réponses)
- `ParlerDeBouffeATable/Models/Question.swift` — 300 questions food avec placeholders [DEVINEUR]/[CIBLE]
- `ParlerDeBouffeATable/Views/HomeView.swift` — Titre gradient orange/jaune + bouton Commencer
- `ParlerDeBouffeATable/Views/PlayersView.swift` — Ajout 3-8 joueurs, validation, suppression
- `ParlerDeBouffeATable/Views/QuestionView.swift` — Affiche question avec prénoms injectés
- `ParlerDeBouffeATable/Views/SecretAnswerView.swift` — Cible entre sa réponse secrète
- `ParlerDeBouffeATable/Views/GuessView.swift` — Devineur entre sa devinette
- `ParlerDeBouffeATable/Views/RevealView.swift` — Révélation côte à côte avec animation

### Features
- Flow complet : Home → Players → Question → Secret → Guess → Reveal → loop
- Tirage au sort de 2 joueurs distincts par round
- Questions jamais répétées (reset quand toutes utilisées)
- UI fond sombre, typo 22pt+, emojis food, gradient orange/jaune
- Animations de transition entre les vues
- Bouton "Fin de la partie" sur RevealView pour revenir à l'accueil
- Orientation portrait uniquement sur iPhone
- Build vérifié : BUILD SUCCEEDED

## v1.1 - 300 questions (2026-03-06)

- Banque de questions passée de 35 à 300
- 5 catégories : Préférences classiques (50), Fast-food & Guilty Pleasures (50), Comportements en cuisine (50), Comportements à table & Manies (50), Goûts extrêmes, Dégoûts & Aventures (50), Convictions, Opinions & Débats (50)
- Build vérifié : BUILD SUCCEEDED

## v1.2 - Question Libre (2026-03-06)

### Nouvelle fonctionnalité
- Bouton secondaire "Je pose ma propre question 🎤" sur QuestionView
- Flow alternatif : CustomQuestionView → LiveAnswerView → RevealView
- Le devineur pose sa question à voix haute (pas de saisie texte)
- La cible entre sa réponse dans un TextField
- RevealView adaptée : affiche uniquement la réponse de la cible en mode custom

### Fichiers modifiés
- `Models/GameState.swift` — Ajout phases `customQuestion`/`liveAnswer`, propriétés `isCustomFlow`/`liveAnswer`, méthode `startCustomFlow()`
- `ContentView.swift` — Routing des 2 nouvelles phases
- `Views/QuestionView.swift` — Ajout bouton secondaire "Question Libre"
- `Views/RevealView.swift` — Affichage conditionnel selon `isCustomFlow`

### Fichiers créés
- `Views/CustomQuestionView.swift` — Écran instruction "pose ta question à voix haute"
- `Views/LiveAnswerView.swift` — TextField pour la réponse en direct de la cible

### Design
- Bouton "Question Libre" visuellement secondaire (texte blanc semi-transparent, sans fond)
- Nouveaux écrans cohérents avec le style existant (fond sombre, grande typo, emojis)
- Build vérifié : BUILD SUCCEEDED

## v1.3 - Neobrutalist + Liquid Glass redesign (2026-03-06)

### Fichier créé
- `Theme.swift` — Palette de couleurs (terracotta, darkBrown, warmCream, oliveGreen, mustardYellow, wineRed) + modifiers réutilisables (BrutalistCard, GlassCard, GlassSpeechBubble, BrutalistButton, SecondaryBrutalistButton) + shape SpeechBubble

### Fichiers modifiés (tous les 10 écrans)
- `ContentView.swift` — Background terracotta→darkBrown gradient
- `Views/HomeView.swift` — Titre serif warmCream, glass speech bubble central, brutalist CTA
- `Views/PlayersView.swift` — Stickers joueurs brutalist cream, input glass card, bouton + brutalist
- `Views/QuestionView.swift` — Question dans glass speech bubble, boutons brutalist/secondary
- `Views/SecretAnswerView.swift` — Overlay intime darkBrown, titre wineRed, input glass card
- `Views/GuessView.swift` — Titre mustardYellow, input glass card, bouton brutalist
- `Views/RevealView.swift` — Cartes réponse brutalist cream (oliveGreen/wineRed), animations conservées
- `Views/CustomQuestionView.swift` — Instructions dans glass card, bouton brutalist
- `Views/LiveAnswerView.swift` — Input glass card, bouton brutalist

### Design system
- Palette : terracotta #8B2E0F, darkBrown #2C1A0E, warmCream #F5ECD7, oliveGreen #4A5E2F, mustardYellow #D4A017, wineRed #7A1A1A
- Neobrutalist : bordures noires 3-5pt, hard shadows 4-5px offset, flat fills, serif titres
- Liquid Glass : ultraThinMaterial + terracotta 20% overlay, bordures brutalist par-dessus
- Speech bubble shape inspirée de l'icône app
- Build vérifié : BUILD SUCCEEDED

## v1.4 - QuestionView & CustomQuestionView warm bistro redesign (2026-03-06)

### Fichiers modifiés
- `Views/QuestionView.swift` — Refonte complète : player pills (devineur 🍴 + cible 🥖) en HStack en haut, question dans .warmGlassBubble() avec typo serif 26pt black, bouton primaire .primaryButton() mustard yellow, bouton secondaire .secondaryButton() cream pill
- `Views/CustomQuestionView.swift` — Refonte complète : contenu centré dans .warmGlassCard() (emoji 🎤, noms en mustardYellow serif bold, instruction en warmCream), bouton primaire .primaryButton()

### Design
- Migration des anciens modifiers (.glassSpeechBubble, .brutalistButton, .secondaryBrutalistButton) vers le nouveau design system Theme.swift (.warmGlassBubble, .primaryButton, .secondaryButton, .playerPill, .warmGlassCard)
- Cohérent avec la charte warm bistro : fond chocolat/brun, accents mustard yellow, texte cream

## v1.5 - 981 questions (2026-03-06)

- Banque de questions passée de 300 à **981 questions**
- 20 catégories (~50 chacune) :
  1. Préférences classiques
  2. Fast-food & Guilty Pleasures
  3. Comportements en cuisine
  4. Comportements à table & Manies
  5. Goûts extrêmes, Dégoûts & Aventures
  6. Convictions, Opinions & Débats
  7. Souvenirs & Nostalgie food
  8. Scénarios hypothétiques & Dilemmes
  9. Habitudes secrètes & Honteuses
  10. Restaurants & Sorties
  11. Cuisine du monde
  12. Petit-déjeuner & Brunch
  13. Desserts & Sucré
  14. Apéro & Snacking
  15. Boissons (alcool & sans alcool)
  16. Cuisine & Recettes
  17. Food Culture & Pop Culture
  18. Dates, Romance & Food
  19. Dilemmes impossibles
  20. Questions WTF & Absurdes
- Build vérifié : BUILD SUCCEEDED

## v2.0 - Bouillon Chartier 1896 Redesign (2026-03-06)

### Design system complet
- Palette : ivoire #F7F3E8, wineRed #8B1A1A, darkInk #1C1008, fadedInk #4A3728, ruleColor #C4A882, stampRed #A01515
- Typographie : Playfair Display (Black/Regular/Bold) + DM Serif Display Italic
- 4 fichiers .ttf téléchargés depuis Google Fonts, ajoutés au bundle Xcode avec Info.plist UIAppFonts
- Aucun border-radius, aucune shadow - flat paper-like, coins carrés partout

### Composants réutilisables (Theme.swift)
- **ChartierDivider** : ligne horizontale ruleColor avec ornement optionnel centré
- **ChartierSectionHeader** : titre uppercase wineRed avec ChartierDivider au-dessus/en-dessous
- **ChartierCard** : bordure rectangulaire ruleColor 1pt, fond ivoire, sans rounded corners
- **StampButton** : CTA principal, fond stampRed, texte blanc uppercase serif, scale 0.97 au press, haptic feedback
- **GhostButton** : texte wineRed avec underline, sans fill ni bordure
- **PlayerTag** : nom uppercase wineRed avec tracking
- **LeaderLine** : texte gauche + pointillés + détail droite (style menu Chartier)

### Écrans redesignés (10 fichiers)
- **HomeView** : cadre décoratif wineRed 4pt, titre Playfair Display Black, "A TABLE" en italic, sample question, dividers
- **PlayersView** : section "LES CONVIVES", input bottom-border only, joueurs en lignes uppercase avec dividers
- **QuestionView** : section "LA QUESTION DU SOIR", PlayerTag pour devineur/cible, question en Playfair 22pt
- **SecretAnswerView** : vignette radiale, section "REPONSE SECRETE", italic instruction, ChartierCard input
- **GuessView** : section "A TON AVIS...", rappel question en italic, ChartierCard input
- **RevealView** : section "LE VERDICT", 2 ChartierCards empilées avec fade-in staggeré (0.15s), GhostButton "Fin de la partie"
- **CustomQuestionView** : section "QUESTION LIBRE", noms en wineRed, ChartierCard instructions
- **LiveAnswerView** : section "REPONSE EN DIRECT", ChartierCard input

### Règles globales appliquées
- Background ivoire partout, light mode forcé (.preferredColorScheme(.light))
- Transitions .opacity 0.25s sur toutes les vues
- Haptic feedback UIImpactFeedbackGenerator(.light) sur StampButton
- Zero emojis (sauf ornements food sparingly)
- Zéro rounded corners, zéro drop shadows

### Fichiers modifiés
- `ParlerDeBouffeATableApp.swift` : .light au lieu de .dark
- `ContentView.swift` : fond Color.ivoire, transitions .opacity
- `Theme.swift` : refonte complète (ancien neobrutalist -> Chartier 1896)
- Tous les 8 fichiers Views/

### Fichiers créés
- `Fonts/PlayfairDisplay-Variable.ttf`
- `Fonts/PlayfairDisplay-Italic-Variable.ttf`
- `Fonts/DMSerifDisplay-Regular.ttf`
- `Fonts/DMSerifDisplay-Italic.ttf`
- `Info.plist` (UIAppFonts)

### Xcode project
- `project.pbxproj` : ajout groupe Fonts, 4 font files en Resources, référence Info.plist
- Build vérifié : BUILD SUCCEEDED

## v2.1 - Tri des questions + boutons de choix (2026-03-06)

### Tri des 103 questions "tu préfères"
- **35 questions gardées comme choix binaire** avec options sélectionnables par boutons (pizza/sushis, café/thé, raclette/fondue, etc.)
- **67 questions converties en questions ouvertes** (ex: "préfère le tiramisu ou la crème brûlée" → "quel dessert italien commanderait-il/elle au restaurant ?")
- **1 question supprimée** (doublon/faux positif)
- 3 questions restantes utilisent "préfère" dans un contexte ouvert (acceptable)

### Nouveau composant : OptionButton (Theme.swift)
- Bouton de sélection style Chartier : fond ivoire au repos, fond stampRed quand sélectionné
- Bordure ruleColor/stampRed, typo Playfair 20pt
- Haptic feedback au tap

### Modèle Question modifié
- `Question.swift` : ajout champ `options: [String]?` et `hasOptions` computed property
- `GameState.swift` : ajout `currentQuestionHasOptions` et `currentQuestionOptions` helpers

### Vues modifiées
- `SecretAnswerView.swift` : affiche des OptionButton au lieu du TextField quand la question a des options
- `GuessView.swift` : idem, boutons de choix au lieu du TextField
- Les deux vues conservent le TextField pour les questions ouvertes

### Build vérifié : BUILD SUCCEEDED

## v2.2 - Multi-joueurs & Réponse devineur en custom (2026-03-06)

### Nouvelle mécanique : plusieurs cibles par round
- Nombre aléatoire de cibles : de 1 à N-1 joueurs (tous sauf le devineur)
- Chaque cible répond secrètement à la question (passage du téléphone)
- Écran "Passe le téléphone à [NOM]" entre chaque cible avec compteur X/N
- Le devineur entre sa devinette une fois que toutes les cibles ont répondu
- Reveal affiche toutes les réponses en cascade animée (ScrollView)

### Custom flow : le devineur répond aussi
- En "Question Libre", le devineur pose sa question à voix haute
- Chaque cible entre sa réponse (passage du téléphone avec écran intermédiaire)
- Le devineur entre AUSSI sa propre réponse (nouveau : avant il ne faisait que poser la question)
- Reveal affiche la réponse du devineur + toutes les réponses des cibles

### Modèle (GameState.swift)
- `cible: String` → `cibles: [String]` (tableau de joueurs cibles)
- `secretAnswer: String` → `secretAnswers: [String: String]` (dictionnaire joueur→réponse)
- `liveAnswer: String` supprimé (plus nécessaire)
- Ajout `currentCibleIndex: Int` pour tracker le tour de passage
- Ajout computed properties : `currentCible`, `isLastCible`, `isMultiCible`
- `advanceToNextCible()` pour passer au joueur suivant

### Vues modifiées (7 fichiers)
- `QuestionView` — Affiche plusieurs PlayerTag cibles si multi-cible
- `SecretAnswerView` — Refonte : écran pass-phone + input en alternance, boucle sur les cibles
- `GuessView` — Ajout nom du devineur en titre wineRed
- `RevealView` — ScrollView avec N+1 cartes (devineur + chaque cible), animation staggerée dynamique
- `CustomQuestionView` — Liste tous les noms des cibles, bouton "TOUT LE MONDE EST PRET"
- `LiveAnswerView` — Refonte : boucle cibles + tour du devineur à la fin, écrans pass-phone

### Build vérifié : BUILD SUCCEEDED

## v2.3 - In-App Purchase : questions premium (2026-03-06)

### Nouvelle fonctionnalité : achat in-app
- 150 questions gratuites, 981 questions après achat (2 euros)
- StoreKit 2 (non-consumable) avec product ID `premium_questions`
- Restauration des achats supportée
- Transaction listener pour gérer les achats en arrière-plan

### Fichier créé
- `Models/StoreManager.swift` — @MainActor ObservableObject, gère le produit StoreKit, l'achat, la restauration et la vérification des entitlements

### Fichiers modifiés
- `Models/Question.swift` — Ajout `freeCount = 150` et `free` computed property
- `Models/GameState.swift` — @MainActor, référence `storeManager`, `availableQuestions` computed (free ou all selon unlock)
- `ParlerDeBouffeATableApp.swift` — Injection `StoreManager` comme EnvironmentObject
- `Views/HomeView.swift` — Section unlock : compteur questions, bouton achat Chartier-style, bouton restauration
- `project.pbxproj` — Ajout StoreManager.swift au projet

### Note pour la mise en production
- Créer le produit `premium_questions` dans App Store Connect (Non-Consumable, 2,00 EUR)
- Ajouter un fichier StoreKit Configuration dans Xcode pour tester en sandbox

### Build vérifié : BUILD SUCCEEDED

## v3.0 - Réponses orales avec compte à rebours (2026-03-07)

### Changement majeur de gameplay
- Les joueurs ne tapent plus leurs réponses : tout se fait à voix haute
- Nouveau flow : Question → Compte à rebours 3-2-1 → "PARLEZ !" → Question suivante
- Plus de passage de téléphone entre les joueurs
- Jeu beaucoup plus dynamique et convivial

### Fichier créé
- `Views/CountdownView.swift` — Écran "A VOS MARQUES" avec rappel question/rôles, compte à rebours animé (3→2→1→PARLEZ!), haptic feedback heavy, boutons suivant/fin

### Fichiers supprimés
- `Views/SecretAnswerView.swift` — Remplacé par CountdownView
- `Views/GuessView.swift` — Remplacé par CountdownView
- `Views/RevealView.swift` — Plus nécessaire (réponses orales)
- `Views/LiveAnswerView.swift` — Remplacé par CountdownView

### Fichiers modifiés
- `Models/GameState.swift` — Phases simplifiées (home/players/question/countdown/customQuestion), suppression secretAnswers/guessAnswer/isCustomFlow et propriétés associées
- `ContentView.swift` — Router mis à jour pour les nouvelles phases
- `Views/QuestionView.swift` — Bouton "TOUT LE MONDE EST PRET" → phase .countdown
- `Views/CustomQuestionView.swift` — Bouton redirige vers .countdown
- `Theme.swift` — Ajout `Chartier.mainTitleFont()` utilisant la police Millie Bold
- `Views/HomeView.swift` — Titre principal en police Millie Bold, capitalisation normale
- `Info.plist` — Ajout Millie-Bold.otf dans UIAppFonts
- `project.pbxproj` — Ajout Millie-Bold.otf + CountdownView.swift, suppression des 4 fichiers obsolètes

### Police ajoutée
- `Fonts/Millie-Bold.otf` — Police Millie Bold pour le titre principal

### Build vérifié : BUILD SUCCEEDED

## v3.1 - Tours équitables, format multi-devineurs & 300 questions gratuites (2026-03-08)

### Rotation équitable des joueurs (cible)
- Système round-robin : chaque joueur devient cible à tour de rôle (fini le random inégal)
- `turnIndex` dans GameState pour tracker la rotation
- Reset du turnIndex quand on relance une partie

### Format multi-devineurs
- Avant : 1 devineur + N cibles
- Maintenant : 1 cible + tous les autres sont devineurs
- Question affichée : "Selon Colin, Martin et Julie, quel est le plat préféré de Marty ?"
- `devineursFormatted` : jointure naturelle avec "et" ("Colin et Martin", "Colin, Martin et Julie")
- QuestionView, CountdownView, CustomQuestionView mis à jour

### Questions gratuites doublées
- `freeCount` passé de 150 à 300
- 150 nouvelles questions ajoutées à la banque (total ~1131)

### Fichiers modifiés
- `Models/GameState.swift` — `devineur` → `devineurs: [String]`, `cibles` → `cible: String`, round-robin, `devineursFormatted`
- `Models/Question.swift` — `formatted(devineurs:cible:)`, `freeCount = 300`
- `Views/QuestionView.swift` — Liste de PlayerTag devineurs, question avec devineursFormatted
- `Views/CountdownView.swift` — Texte "X et Y devinent", "Z répond"
- `Views/CustomQuestionView.swift` — Liste devineurs, texte "Posez votre question"

### Build vérifié : BUILD SUCCEEDED
