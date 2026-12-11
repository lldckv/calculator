import SwiftUI

struct Theme {
    struct KeyColors {
        var background: Color
        var foreground: Color
    }

    var colorScheme: ColorScheme

    // Background
    var background: Color
    var backgroundImage: String?
    var backgroundImageOpacity: Double

    // Surfaces
    var panel: Color
    var primaryText: Color
    var secondaryText: Color
    var errorText: Color

    // Keys
    var digitKey: KeyColors
    var functionKey: KeyColors
    var operatorKey: KeyColors
    var equalsKey: KeyColors
    var memoryKey: KeyColors

    var cornerRadius: CGFloat
    var fontDesign: Font.Design
}

extension Theme {
    static let current: Theme = .dusk
    static let dusk = Theme(
        colorScheme: .dark,
        background: Color(hex: "#364778"),
        backgroundImage: "Background",
        backgroundImageOpacity: 0.45,
        panel: Color(hex: "#1C1838A6"),
        primaryText: Color(hex: "#F5F0FF"),
        secondaryText: Color(hex: "#A79FD1"),
        errorText: Color(hex: "#FF6B81"),
        digitKey: .init(background: Color(hex: "#4f4799d9"), foreground: Color(hex: "#F5F0FF")),
        functionKey: .init(background: Color(hex: "#9c6ab4d9"), foreground: Color(hex: "#F5F0FF")),
        operatorKey: .init(background: Color(hex: "#F4A259"), foreground: Color(hex: "#1A1433")),
        equalsKey: .init(background: Color(hex: "#E8577E"), foreground: Color(hex: "#FFFFFF")),
        memoryKey: .init(background: Color(hex: "#2F2A5CCC"), foreground: Color(hex: "#CFC6FF")),
        cornerRadius: 18,
        fontDesign: .rounded
    )

    // static let paper = Theme(
    //     colorScheme: .light,
    //     background: Color(hex: "#F4EFE6"),
    //     backgroundImage: "Background",
    //     backgroundImageOpacity: 0.12,
    //     panel: Color(hex: "#FFFFFFB3"),
    //     primaryText: Color(hex: "#2B2A33"),
    //     secondaryText: Color(hex: "#7A7685"),
    //     errorText: Color(hex: "#C8323F"),
    //     digitKey: .init(background: Color(hex: "#FFFFFFE6"), foreground: Color(hex: "#2B2A33")),
    //     functionKey: .init(background: Color(hex: "#E2DCCF"), foreground: Color(hex: "#2B2A33")),
    //     operatorKey: .init(background: Color(hex: "#2F6F73"), foreground: Color(hex: "#FFFFFF")),
    //     equalsKey: .init(background: Color(hex: "#D9822B"), foreground: Color(hex: "#FFFFFF")),
    //     memoryKey: .init(background: Color(hex: "#EAE4D8"), foreground: Color(hex: "#2F6F73")),
    //     cornerRadius: 12,
    //     fontDesign: .default
    // )
}

private struct ThemeKey: EnvironmentKey {
    static let defaultValue: Theme = .current
}

extension EnvironmentValues {
    var theme: Theme {
        get { self[ThemeKey.self] }
        set { self[ThemeKey.self] = newValue }
    }
}
