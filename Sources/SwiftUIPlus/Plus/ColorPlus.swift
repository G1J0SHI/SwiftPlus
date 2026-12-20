import SwiftUI

/// Color hex conversion extensions.
public extension Color {
    /// Creates a `Color` from a `#RGB`, `#RRGGBB`, or `#RRGGBBAA` hex string (leading `#` optional).
    init?(hex: String) {
        let cleaned = hex.filter { !$0.isWhitespace && $0 != "#" }
        let expanded: String
        switch cleaned.count {
        case 3:
            expanded = cleaned.map { "\($0)\($0)" }.joined() + "FF"
        case 6:
            expanded = cleaned + "FF"
        case 8:
            expanded = cleaned
        default:
            return nil
        }

        guard let value = UInt64(expanded, radix: 16) else { return nil }
        let r = Double((value & 0xFF00_0000) >> 24) / 255.0
        let g = Double((value & 0x00FF_0000) >> 16) / 255.0
        let b = Double((value & 0x0000_FF00) >> 8) / 255.0
        let a = Double(value & 0x0000_00FF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }

    /// Returns an uppercase `#RRGGBB` or `#RRGGBBAA` hex string resolved in the default environment.
    func hexString(includeAlpha: Bool = false) -> String {
        let resolved = resolve(in: EnvironmentValues())
        let hexByte: (Float) -> String = { component in
            let byte = max(0, min(255, Int((component * 255).rounded())))
            let hex = String(byte, radix: 16, uppercase: true)
            return hex.count == 1 ? "0" + hex : hex
        }
        let rgb = "#" + hexByte(resolved.red) + hexByte(resolved.green) + hexByte(resolved.blue)
        return includeAlpha ? rgb + hexByte(resolved.opacity) : rgb
    }

    /// Random opaque sRGB color (useful for previews and prototyping).
    static var random: Color {
        Color(
            .sRGB,
            red: .random(in: 0 ... 1),
            green: .random(in: 0 ... 1),
            blue: .random(in: 0 ... 1),
            opacity: 1
        )
    }
}
