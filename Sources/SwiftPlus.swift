/// Namespace exposing static wrappers for `SwiftPlus` extensions.
public enum SwiftPlus {}

/// Static `String` extension wrappers.
public extension SwiftPlus {
    static func isNumeric(_ string: String) -> Bool { string.isNumeric }
    static func isAlphabetic(_ string: String) -> Bool { string.isAlphabetic }
    static func isAlphanumeric(_ string: String) -> Bool { string.isAlphanumeric }
    static func capitalized(_ string: String) -> String { string.capitalized }
    static func trimmed(_ string: String) -> String { string.trimmed }
    static func firstWord(_ string: String) -> String? { string.firstWord }
    static func lastWord(_ string: String) -> String? { string.lastWord }
    static func toInt(_ string: String) -> Int? { string.toInt }
    static func toDouble(_ string: String) -> Double? { string.toDouble }
    static func toBool(_ string: String) -> Bool? { string.toBool }
}

/// Static `Character` extension wrappers.
public extension SwiftPlus {
    static func isVowel(_ character: Character) -> Bool { character.isVowel }
    static func isConsonant(_ character: Character) -> Bool { character.isConsonant }
    static func isDigit(_ character: Character) -> Bool { character.isDigit }
    static func isWhitespaceOrNewline(_ character: Character) -> Bool { character.isWhitespaceOrNewline }
    static func isSpecialCharacter(_ character: Character) -> Bool { character.isSpecialCharacter }
    static func uppercased(_ character: Character) -> Character { character.uppercased }
    static func lowercased(_ character: Character) -> Character { character.lowercased }
    static func toAscii(_ character: Character) -> Int? { character.toAscii }
    static func toInt(_ character: Character) -> Int? { character.toInt }
    static func toString(_ character: Character) -> String { character.toString }
}

/// Static `Int` extension wrappers.
public extension SwiftPlus {
    static func isEven(_ int: Int) -> Bool { int.isEven }
    static func isOdd(_ int: Int) -> Bool { int.isOdd }
    static func isPrime(_ int: Int) -> Bool { int.isPrime }
    static func toBinary(_ int: Int) -> String { int.toBinary }
    static func toHexadecimal(_ int: Int) -> String { int.toHexadecimal }
    static func toOctal(_ int: Int) -> String { int.toOctal }
    static func factorial(_ int: Int) -> Int { int.factorial }
    static func absolute(_ int: Int) -> Int { int.absolute }
    static func squared(_ int: Int) -> Int { int.squared }
    static func cubed(_ int: Int) -> Int { int.cubed }
}

/// Static `Double` extension wrappers.
public extension SwiftPlus {
    static func toInt(_ double: Double) -> Int { double.toInt }
    static func ln(_ double: Double) -> Double { double.ln }
    static func log10(_ double: Double) -> Double { double.log10 }
    static func exp(_ double: Double) -> Double { double.exp }
    static func absolute(_ double: Double) -> Double { double.absolute }
    static func squared(_ double: Double) -> Double { double.squared }
    static func cubed(_ double: Double) -> Double { double.cubed }
    static func sine(_ double: Double) -> Double { double.sine }
    static func cosine(_ double: Double) -> Double { double.cosine }
    static func tangent(_ double: Double) -> Double { double.tangent }
}

/// Static `Bool` extension wrappers.
public extension SwiftPlus {
    static func isTrue(_ bool: Bool) -> Bool { bool.isTrue }
    static func isFalse(_ bool: Bool) -> Bool { bool.isFalse }
    static func toggled(_ bool: Bool) -> Bool { bool.toggled }
    static func toString(_ bool: Bool) -> String { bool.toString }
    static func toInt(_ bool: Bool) -> Int { bool.toInt }
}
