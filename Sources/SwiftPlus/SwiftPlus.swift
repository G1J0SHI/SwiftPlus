import Foundation

/// Namespace exposing static wrappers for `SwiftPlus` extensions.
public enum SwiftPlus {
    /// Current semantic version of `SwiftPlus`.
    public static let version = "2.0.0"
}

/// Static `String` extension wrappers.
public extension SwiftPlus {
    static func isNumeric(_ string: String) -> Bool { string.isNumeric }
    static func isAlphabetic(_ string: String) -> Bool { string.isAlphabetic }
    static func isAlphanumeric(_ string: String) -> Bool { string.isAlphanumeric }
    static func isNotEmpty(_ string: String) -> Bool { string.isNotEmpty }
    static func isBlank(_ string: String) -> Bool { string.isBlank }
    static func capitalizedFirst(_ string: String) -> String { string.capitalizedFirst }
    static func trimmed(_ string: String) -> String { string.trimmed }
    static func removingWhitespace(_ string: String) -> String { string.removingWhitespace }
    static func lines(_ string: String) -> [String] { string.lines }
    static func truncated(_ string: String, to maxLength: Int, trailing: String = "…") -> String {
        string.truncated(to: maxLength, trailing: trailing)
    }

    static func occurrences(of substring: String, in string: String) -> Int {
        string.occurrences(of: substring)
    }

    static func words(_ string: String) -> [String] { string.words }
    static func reversedWords(_ string: String) -> String { string.reversedWords }
    static func firstWord(_ string: String) -> String? { string.firstWord }
    static func lastWord(_ string: String) -> String? { string.lastWord }
    static func toInt(_ string: String) -> Int? { string.toInt }
    static func toDouble(_ string: String) -> Double? { string.toDouble }
    static func toBool(_ string: String) -> Bool? { string.toBool }
    static func nilIfEmpty(_ string: String) -> String? { string.nilIfEmpty }
    static func nilIfBlank(_ string: String) -> String? { string.nilIfBlank }
    static func digitsOnly(_ string: String) -> String { string.digitsOnly }
    static func removingPrefix(_ prefix: String, from string: String) -> String {
        string.removingPrefix(prefix)
    }

    static func removingSuffix(_ suffix: String, from string: String) -> String {
        string.removingSuffix(suffix)
    }

    static func isValidEmail(_ string: String) -> Bool { string.isValidEmail }
    static func isValidURL(_ string: String) -> Bool { string.isValidURL }
    static func urlEncoded(_ string: String) -> String? { string.urlEncoded }
    static func base64Encoded(_ string: String) -> String { string.base64Encoded }
    static func base64Decoded(_ string: String) -> String? { string.base64Decoded }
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
    static func isPositive(_ int: Int) -> Bool { int.isPositive }
    static func isNegative(_ int: Int) -> Bool { int.isNegative }
    static func isZero(_ int: Int) -> Bool { int.isZero }
    static func isDivisible(_ int: Int, by other: Int) -> Bool { int.isDivisible(by: other) }
    static func isPrime(_ int: Int) -> Bool { int.isPrime }
    static func toBinary(_ int: Int) -> String { int.toBinary }
    static func toHexadecimal(_ int: Int) -> String { int.toHexadecimal }
    static func toOctal(_ int: Int) -> String { int.toOctal }
    static func factorial(_ int: Int) -> Int? { int.factorial }
    static func digits(_ int: Int) -> [Int] { int.digits }
    static func digitCount(_ int: Int) -> Int { int.digitCount }
    static func gcd(_ a: Int, _ b: Int) -> Int? { a.gcd(with: b) }
    static func lcm(_ a: Int, _ b: Int) -> Int? { a.lcm(with: b) }
    static func times(_ count: Int, _ body: () -> Void) { count.times(body) }
    static func absolute(_ int: Int) -> Int { int.absolute }
    static func squared(_ int: Int) -> Int { int.squared }
    static func cubed(_ int: Int) -> Int { int.cubed }
}

/// Static `Double` extension wrappers.
public extension SwiftPlus {
    static func toInt(_ double: Double) -> Int { double.toInt }
    static func isWhole(_ double: Double) -> Bool { double.isWhole }
    static func rounded(_ double: Double, toPlaces places: Int) -> Double { double.rounded(toPlaces: places) }
    static func ln(_ double: Double) -> Double { double.ln }
    static func log10(_ double: Double) -> Double { double.log10 }
    static func exp(_ double: Double) -> Double { double.exp }
    static func absolute(_ double: Double) -> Double { double.absolute }
    static func squared(_ double: Double) -> Double { double.squared }
    static func cubed(_ double: Double) -> Double { double.cubed }
    static func sine(_ double: Double) -> Double { double.sine }
    static func cosine(_ double: Double) -> Double { double.cosine }
    static func tangent(_ double: Double) -> Double { double.tangent }
    static func toDegrees(_ double: Double) -> Double { double.toDegrees }
    static func toRadians(_ double: Double) -> Double { double.toRadians }
    static func isApproximatelyEqual(_ lhs: Double, to rhs: Double, tolerance: Double = 1e-9) -> Bool {
        lhs.isApproximatelyEqual(to: rhs, tolerance: tolerance)
    }
}

/// Static `Bool` extension wrappers.
public extension SwiftPlus {
    static func isTrue(_ bool: Bool) -> Bool { bool.isTrue }
    static func isFalse(_ bool: Bool) -> Bool { bool.isFalse }
    static func toggled(_ bool: Bool) -> Bool { bool.toggled }
    static func toString(_ bool: Bool) -> String { bool.toString }
    static func asYesNo(_ bool: Bool) -> String { bool.asYesNo }
    static func toInt(_ bool: Bool) -> Int { bool.toInt }
}

/// Static `Collection` and `Sequence` extension wrappers.
public extension SwiftPlus {
    static func isNotEmpty<C: Collection>(_ collection: C) -> Bool { collection.isNotEmpty }
    static func safeElement<C: Collection>(_ collection: C, at index: C.Index) -> C.Element? {
        collection[safe: index]
    }

    static func chunked<C: Collection>(_ collection: C, into size: Int) -> [[C.Element]] {
        collection.chunked(into: size)
    }

    static func unique<S: Sequence>(_ sequence: S) -> [S.Element] where S.Element: Hashable {
        sequence.unique()
    }

    static func grouped<S: Sequence, K: Hashable>(_ sequence: S, by keyForElement: (S.Element) -> K) -> [K: [S.Element]] {
        sequence.grouped(by: keyForElement)
    }

    static func sum<S: Sequence>(_ sequence: S) -> S.Element where S.Element: AdditiveArithmetic {
        sequence.sum
    }

    static func average<C: Collection>(_ collection: C) -> C.Element? where C.Element: BinaryFloatingPoint {
        collection.average
    }
}

/// Static `Optional` extension wrappers.
public extension SwiftPlus {
    static func isNil<T>(_ optional: T?) -> Bool { optional.isNil }
    static func isNotNil<T>(_ optional: T?) -> Bool { optional.isNotNil }
    static func or<T>(_ optional: T?, _ defaultValue: @autoclosure () -> T) -> T {
        optional.or(defaultValue())
    }

    static func orThrow<T>(_ optional: T?, _ error: @autoclosure () -> any Error) throws -> T {
        try optional.orThrow(error())
    }

    static func orEmpty(_ optional: String?) -> String { optional.orEmpty }
    static func isNilOrBlank(_ optional: String?) -> Bool { optional.isNilOrBlank }
    static func isNilOrEmpty<C: Collection>(_ optional: C?) -> Bool { optional.isNilOrEmpty }
}

/// Static `Comparable` extension wrappers.
public extension SwiftPlus {
    static func clamped<T: Comparable>(_ value: T, to range: ClosedRange<T>) -> T {
        value.clamped(to: range)
    }

    static func isBetween<T: Comparable>(_ value: T, _ lower: T, and upper: T) -> Bool {
        value.isBetween(lower, and: upper)
    }
}

/// Static `Date` extension wrappers.
public extension SwiftPlus {
    static func isToday(_ date: Date) -> Bool { date.isToday }
    static func isYesterday(_ date: Date) -> Bool { date.isYesterday }
    static func isTomorrow(_ date: Date) -> Bool { date.isTomorrow }
    static func isWeekend(_ date: Date) -> Bool { date.isWeekend }
    static func isInPast(_ date: Date) -> Bool { date.isInPast }
    static func isInFuture(_ date: Date) -> Bool { date.isInFuture }
    static func startOfDay(_ date: Date) -> Date { date.startOfDay }
    static func endOfDay(_ date: Date) -> Date { date.endOfDay }
    static func adding(to date: Date, days: Int = 0, hours: Int = 0, minutes: Int = 0) -> Date {
        date.adding(days: days, hours: hours, minutes: minutes)
    }

    static func iso8601String(_ date: Date) -> String { date.iso8601String }
}

/// Static `Dictionary` extension wrappers.
public extension SwiftPlus {
    static func hasKey<K: Hashable, V>(_ key: K, in dictionary: [K: V]) -> Bool {
        dictionary.hasKey(key)
    }

    static func merging<K: Hashable, V>(_ dictionary: [K: V], with other: [K: V]) -> [K: V] {
        dictionary.merging(with: other)
    }

    static func mapKeys<K: Hashable, V, T: Hashable>(_ dictionary: [K: V], _ transform: (K) -> T) -> [T: V] {
        dictionary.mapKeys(transform)
    }
}

/// Static `URL` extension wrappers.
public extension SwiftPlus {
    static func queryParameters(_ url: URL) -> [String: String] { url.queryParameters }
    static func appending(to url: URL, queryItem name: String, value: String?) -> URL? {
        url.appending(queryItem: name, value: value)
    }
}

/// Static `Data` extension wrappers.
public extension SwiftPlus {
    static func hexString(_ data: Data) -> String { data.hexString }
    static func utf8String(_ data: Data) -> String? { data.utf8String }
    static func prettyPrintedJSON(_ data: Data) -> String? { data.prettyPrintedJSON }
}

/// Static `Result` extension wrappers.
public extension SwiftPlus {
    static func value<S, F: Error>(_ result: Result<S, F>) -> S? { result.value }
    static func error<S, F: Error>(_ result: Result<S, F>) -> F? { result.error }
    static func isSuccess<S, F: Error>(_ result: Result<S, F>) -> Bool { result.isSuccess }
    static func isFailure<S, F: Error>(_ result: Result<S, F>) -> Bool { result.isFailure }
}

/// Static async extension wrappers.
public extension SwiftPlus {
    static func asyncMap<S: Sequence, T>(_ sequence: S, _ transform: (S.Element) async throws -> T) async rethrows -> [T] {
        try await sequence.asyncMap(transform)
    }

    static func asyncCompactMap<S: Sequence, T>(_ sequence: S, _ transform: (S.Element) async throws -> T?) async rethrows -> [T] {
        try await sequence.asyncCompactMap(transform)
    }

    static func sleep(seconds: Double) async throws {
        try await Task.sleep(seconds: seconds)
    }
}

/// Static `Bundle` extension wrappers.
public extension SwiftPlus {
    static func appVersion(_ bundle: Bundle = .main) -> String? { bundle.appVersion }
    static func buildNumber(_ bundle: Bundle = .main) -> String? { bundle.buildNumber }
    static func displayName(_ bundle: Bundle = .main) -> String? { bundle.displayName }
}
