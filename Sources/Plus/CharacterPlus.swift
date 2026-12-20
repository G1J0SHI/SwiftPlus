/// Character convenience extensions.
public extension Character {
    /// Returns `true` if this character is an ASCII vowel (`a`, `e`, `i`, `o`, `u`).
    var isVowel: Bool {
        "aeiouAEIOU".contains(self)
    }

    /// Returns `true` if this character is a letter and not an ASCII vowel.
    var isConsonant: Bool {
        isLetter && !isVowel
    }

    /// Returns `true` if this character represents a number.
    var isDigit: Bool {
        isNumber
    }

    /// Returns `true` if this character is whitespace or a newline.
    var isWhitespaceOrNewline: Bool {
        isWhitespace || isNewline
    }

    /// Returns `true` if this character is neither a letter, number, nor whitespace.
    var isSpecialCharacter: Bool {
        !isLetter && !isNumber && !isWhitespace && !isNewline
    }

    /// Returns the single-character uppercased form, or `self` when uppercasing
    /// expands to multiple characters (for example, `"ß"` → `"SS"`).
    var uppercased: Character {
        let result = String(self).uppercased()
        return result.count == 1 ? result[result.startIndex] : self
    }

    /// Returns the single-character lowercased form, or `self` when lowercasing
    /// expands to multiple characters.
    var lowercased: Character {
        let result = String(self).lowercased()
        return result.count == 1 ? result[result.startIndex] : self
    }

    /// Returns the ASCII scalar value when available.
    var toAscii: Int? {
        asciiValue.map(Int.init)
    }

    /// Returns the integer value of a decimal digit character, or `nil`.
    var toInt: Int? {
        Int(String(self))
    }

    /// Converts this character to a single-character `String`.
    var toString: String {
        String(self)
    }
}
