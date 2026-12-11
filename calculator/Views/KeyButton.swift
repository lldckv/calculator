import SwiftUI
import CalculatorCore

struct KeyButton: View {
    let key: Key
    let label: String
    var fontSize: CGFloat = 26
    let action: () -> Void

    @Environment(\.theme) private var theme

    var body: some View {
        let colors = theme.colors(for: key.style)
        let shape = RoundedRectangle(cornerRadius: theme.cornerRadius, style: .continuous)

        Button(action: action) {
            content
                .font(.system(size: fontSize, weight: .medium, design: theme.fontDesign))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .foregroundStyle(colors.foreground)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(colors.background, in: shape)
                .contentShape(shape)
        }
        .buttonStyle(PressScaleButtonStyle())
        .accessibilityIdentifier(key.accessibilityID)
        .accessibilityLabel(key.spokenLabel)
    }

    @ViewBuilder
    private var content: some View {
        if let symbol = key.systemImage {
            Image(systemName: symbol)
        } else {
            Text(label)
        }
    }
}

struct PressScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .brightness(configuration.isPressed ? 0.08 : 0)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}
