import SwiftUI
import UIKit

// MARK: - Color Palette (Bouillon Chartier 1896)

extension Color {
    static let ivoire = Color(red: 0xF7/255, green: 0xF3/255, blue: 0xE8/255)
    static let wineRed = Color(red: 0x8B/255, green: 0x1A/255, blue: 0x1A/255)
    static let darkInk = Color(red: 0x1C/255, green: 0x10/255, blue: 0x08/255)
    static let fadedInk = Color(red: 0x4A/255, green: 0x37/255, blue: 0x28/255)
    static let ruleColor = Color(red: 0xC4/255, green: 0xA8/255, blue: 0x82/255)
    static let stampRed = Color(red: 0xA0/255, green: 0x15/255, blue: 0x15/255)
}

// MARK: - Typography

struct Chartier {
    static func mainTitleFont(size: CGFloat) -> Font {
        .custom("Millie-Bold", size: size)
    }

    static func titleFont(size: CGFloat) -> Font {
        .custom("PlayfairDisplayRoman-Black", size: size)
    }

    static func bodyFont(size: CGFloat) -> Font {
        .custom("PlayfairDisplay-Regular", size: size)
    }

    static func labelFont(size: CGFloat) -> Font {
        .custom("DMSerifDisplay-Italic", size: size)
    }

    static func boldFont(size: CGFloat) -> Font {
        .custom("PlayfairDisplayRoman-Bold", size: size)
    }
}

// MARK: - ChartierDivider

struct ChartierDivider: View {
    var ornament: String? = nil

    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(Color.ruleColor)
                .frame(height: 1)
            if let ornament {
                Text(ornament)
                    .font(Chartier.bodyFont(size: 12))
                    .foregroundColor(.ruleColor)
                Rectangle()
                    .fill(Color.ruleColor)
                    .frame(height: 1)
            }
        }
    }
}

// MARK: - ChartierSectionHeader

struct ChartierSectionHeader: View {
    let title: String

    var body: some View {
        VStack(spacing: 8) {
            ChartierDivider(ornament: nil)
            Text(title)
                .font(Chartier.titleFont(size: 14))
                .tracking(3)
                .textCase(.uppercase)
                .foregroundColor(.wineRed)
                .multilineTextAlignment(.center)
            ChartierDivider(ornament: nil)
        }
        .padding(.horizontal, 32)
    }
}

// MARK: - ChartierCard

struct ChartierCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color.ivoire)
            .overlay(
                Rectangle()
                    .stroke(Color.ruleColor, lineWidth: 1)
            )
    }
}

// MARK: - StampButton

struct StampButton: View {
    let title: String
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: {
            let impact = UIImpactFeedbackGenerator(style: .light)
            impact.impactOccurred()
            action()
        }) {
            Text(title)
                .font(Chartier.titleFont(size: 17))
                .tracking(2)
                .textCase(.uppercase)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(isEnabled ? Color.stampRed : Color.ruleColor)
        }
        .disabled(!isEnabled)
        .buttonStyle(StampButtonStyle())
    }
}

struct StampButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

// MARK: - GhostButton

struct GhostButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Text(title)
                    .font(Chartier.bodyFont(size: 15))
                    .foregroundColor(.wineRed)
                Rectangle()
                    .fill(Color.wineRed)
                    .frame(height: 1)
            }
            .fixedSize()
        }
    }
}

// MARK: - OptionButton

struct OptionButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: {
            let impact = UIImpactFeedbackGenerator(style: .light)
            impact.impactOccurred()
            action()
        }) {
            Text(title)
                .font(Chartier.bodyFont(size: 20))
                .foregroundColor(isSelected ? .white : .darkInk)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(isSelected ? Color.stampRed : Color.ivoire)
                .overlay(
                    Rectangle()
                        .stroke(isSelected ? Color.stampRed : Color.ruleColor, lineWidth: isSelected ? 2 : 1)
                )
        }
        .buttonStyle(StampButtonStyle())
    }
}

// MARK: - PlayerTag

struct PlayerTag: View {
    let name: String

    var body: some View {
        Text(name.uppercased())
            .font(Chartier.titleFont(size: 14))
            .tracking(2)
            .foregroundColor(.wineRed)
    }
}

// MARK: - LeaderLine

struct LeaderLine<Trailing: View>: View {
    let leading: String
    let trailing: () -> Trailing

    init(_ leading: String, @ViewBuilder trailing: @escaping () -> Trailing) {
        self.leading = leading
        self.trailing = trailing
    }

    var body: some View {
        HStack(spacing: 4) {
            Text(leading)
                .font(Chartier.bodyFont(size: 17))
                .foregroundColor(.darkInk)
                .lineLimit(1)
            GeometryReader { geo in
                let dotCount = max(1, Int(geo.size.width / 6))
                Text(String(repeating: ".", count: dotCount))
                    .font(Chartier.bodyFont(size: 17))
                    .foregroundColor(.ruleColor)
                    .lineLimit(1)
                    .frame(width: geo.size.width, alignment: .leading)
            }
            .frame(height: 20)
            trailing()
        }
    }
}

// MARK: - View Extensions

extension View {
    func chartierCard() -> some View {
        modifier(ChartierCardModifier())
    }
}
