import SwiftUI

/// Parses "#RRGGBB" or "#RRGGBBAA" into 0...1 components
enum HexColor {
    struct Components: Equatable {
        var red, green, blue, alpha: Double
    }

    static func components(from hex: String) -> Components? {
        var text = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.hasPrefix("#") { text.removeFirst() }
        guard text.count == 6 || text.count == 8, let value = UInt64(text, radix: 16) else { return nil }

        let hasAlpha = text.count == 8
        let r = (value >> (hasAlpha ? 24 : 16)) & 0xFF
        let g = (value >> (hasAlpha ? 16 : 8)) & 0xFF
        let b = (value >> (hasAlpha ? 8 : 0)) & 0xFF
        let a = hasAlpha ? value & 0xFF : 0xFF
        return Components(red: Double(r) / 255, green: Double(g) / 255,
                          blue: Double(b) / 255, alpha: Double(a) / 255)
    }
}

extension Color {
    /// `Color(hex: "#F4A259")`, or with alpha `Color(hex: "#262150D9")`.
    /// Invalid strings become magenta so mistakes are obvious.
    init(hex: String) {
        let c = HexColor.components(from: hex) ?? .init(red: 1, green: 0, blue: 1, alpha: 1)
        self.init(.sRGB, red: c.red, green: c.green, blue: c.blue, opacity: c.alpha)
    }
}
