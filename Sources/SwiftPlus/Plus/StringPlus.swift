import Foundation

/// String convenience extensions.
public extension String {
    /// Returns `true` if non-empty and every character is numeric (includes Unicode numerals).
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

    /// Returns `true` if the string contains at least one character.
    var isNotEmpty: Bool {
        !isEmpty
    }

    /// Returns `true` if the string is empty or contains only whitespace and newline characters.
    var isBlank: Bool {
        allSatisfy(\.isWhitespace)
    }

    /// Uppercases only the first character while preserving the rest of the string.
    var capitalizedFirst: String {
        guard let first else { return "" }
        return String(first).uppercased() + dropFirst()
    }

    /// Strips leading and trailing whitespace and newlines.
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Removes all whitespace and newline characters from the string.
    var removingWhitespace: String {
        filter { !$0.isWhitespace && !$0.isNewline }
    }

    /// Splits the string into lines, preserving empty lines between separators.
    var lines: [String] {
        split(omittingEmptySubsequences: false, whereSeparator: \.isNewline).map(String.init)
    }

    /// Truncates the string to at most `maxLength` characters, appending `trailing` when shortened.
    func truncated(to maxLength: Int, trailing: String = "…") -> String {
        guard maxLength >= 0 else { return "" }
        guard count > maxLength else { return self }
        if maxLength <= trailing.count {
            return String(prefix(maxLength))
        }
        return String(prefix(maxLength - trailing.count)) + trailing
    }

    /// Counts non-overlapping occurrences of `substring` (`0` when empty).
    func occurrences(of substring: String) -> Int {
        guard !substring.isEmpty else { return 0 }
        var total = 0
        var searchStart = startIndex
        while let range = range(of: substring, range: searchStart ..< endIndex) {
            total += 1
            searchStart = range.upperBound
        }
        return total
    }

    /// All whitespace-delimited words in the string.
    var words: [String] {
        split(whereSeparator: \.isWhitespace).map(String.init)
    }

    /// Returns the whitespace-delimited words in reverse order, joined by a single space.
    var reversedWords: String {
        words.reversed().joined(separator: " ")
    }

    /// First whitespace-delimited word, or `nil` when empty or whitespace-only.
    var firstWord: String? {
        split(whereSeparator: \.isWhitespace).first.map(String.init)
    }

    /// Last whitespace-delimited word, or `nil` when empty or whitespace-only.
    var lastWord: String? {
        split(whereSeparator: \.isWhitespace).last.map(String.init)
    }

    /// Parses this string as a base-10 ASCII `Int`, or `nil`.
    var toInt: Int? { Int(self) }

    /// Parses this string as a `Double`, or `nil`.
    var toDouble: Double? { Double(self) }

    /// Parses `true`/`yes`/`1` or `false`/`no`/`0` (case- and whitespace-insensitive).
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

    /// Returns `nil` when empty, otherwise `self`.
    var nilIfEmpty: String? {
        isEmpty ? nil : self
    }

    /// Returns `nil` when empty or whitespace-only, otherwise `self`.
    var nilIfBlank: String? {
        isBlank ? nil : self
    }

    /// Keeps only ASCII decimal digit characters (`0`–`9`).
    var digitsOnly: String {
        filter { $0.isASCII && $0.isNumber }
    }

    /// Returns a copy with `prefix` removed if present, otherwise `self`.
    func removingPrefix(_ prefix: String) -> String {
        guard !prefix.isEmpty, hasPrefix(prefix) else { return self }
        return String(dropFirst(prefix.count))
    }

    /// Returns a copy with `suffix` removed if present, otherwise `self`.
    func removingSuffix(_ suffix: String) -> String {
        guard !suffix.isEmpty, hasSuffix(suffix) else { return self }
        return String(dropLast(suffix.count))
    }

    /// Basic email syntax check (`local@domain.tld`); not full RFC 5322 validation.
    var isValidEmail: Bool {
        let parts = trimmed.split(separator: "@", omittingEmptySubsequences: false)
        guard parts.count == 2 else { return false }
        let local = parts[0]
        let domain = parts[1]
        guard !local.isEmpty, !domain.isEmpty,
              !local.contains(where: \.isWhitespace),
              !domain.contains(where: \.isWhitespace),
              !domain.hasPrefix("."), !domain.hasSuffix("."),
              !domain.contains("..")
        else {
            return false
        }
        let domainParts = domain.split(separator: ".", omittingEmptySubsequences: false)
        return domainParts.count >= 2 && domainParts.last.map { $0.count >= 2 } == true
    }

    /// Returns `true` when this string parses as a URL with both a scheme and host.
    var isValidURL: Bool {
        guard let url = URL(string: trimmed),
              let scheme = url.scheme, !scheme.isEmpty,
              let host = url.host, !host.isEmpty
        else {
            return false
        }
        return true
    }

    /// Percent-encoded string safe for URL query values (encodes `&`, `=`, `+`, `#`, `?`).
    var urlEncoded: String? {
        var allowed = CharacterSet.urlQueryAllowed
        allowed.remove(charactersIn: "&=+#?")
        return addingPercentEncoding(withAllowedCharacters: allowed)
    }

    /// UTF-8 Base64-encoded representation of this string.
    var base64Encoded: String {
        Data(utf8).base64EncodedString()
    }

    /// Decodes this string as UTF-8 Base64, or returns `nil` if invalid.
    var base64Decoded: String? {
        guard let data = Data(base64Encoded: self) else { return nil }
        return String(data: data, encoding: .utf8)
    }
}
