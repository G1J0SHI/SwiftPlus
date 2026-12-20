import Foundation

/// String convenience extensions.
public extension String {
    /// Returns `true` if non-empty and every character is numeric.
    var isNumeric: Bool {
        !isEmpty && allSatisfy(\.isNumber)
    }

    /// Returns `true` if non-empty and every character is a letter.
    var isAlphabetic: Bool {
        !isEmpty && allSatisfy(\.isLetter)
    }

    /// Returns `true` if non-empty and every character is a letter or number.
    var isAlphanumeric: Bool {
        !isEmpty && allSatisfy { $0.isLetter || $0.isNumber }
    }

    /// Uppercases only the first character while preserving the rest of the string.
    var capitalized: String {
        guard let first else { return "" }
        return String(first).uppercased() + dropFirst()
    }

    /// Strips leading and trailing whitespace and newlines.
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// First whitespace-delimited word, or `nil` when empty or whitespace-only.
    var firstWord: String? {
        split(whereSeparator: \.isWhitespace).first.map(String.init)
    }

    /// Last whitespace-delimited word, or `nil` when empty or whitespace-only.
    var lastWord: String? {
        split(whereSeparator: \.isWhitespace).last.map(String.init)
    }

    /// Parses this string as an `Int`, or `nil`.
    var toInt: Int? { Int(self) }

    /// Parses this string as a `Double`, or `nil`.
    var toDouble: Double? { Double(self) }

    /// Parses common boolean literals (`true`/`yes`/`1`, `false`/`no`/`0`),
    /// ignoring surrounding whitespace and letter case.
    var toBool: Bool? {
        switch trimmed.lowercased() {
        case "true", "yes", "1":
            true
        case "false", "no", "0":
            false
        default:
            nil
        }
    }
}
