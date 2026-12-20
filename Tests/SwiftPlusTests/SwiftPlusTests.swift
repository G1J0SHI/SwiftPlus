import Foundation
@testable import SwiftPlus
import Testing

struct SwiftPlusTests {
    @Test func version() {
        #expect(SwiftPlus.version == "2.0.0")
    }
}

/// `String` wrapper tests.
extension SwiftPlusTests {
    @Test func string() {
        #expect(SwiftPlus.isNumeric("123") && !SwiftPlus.isNumeric("12a") && !SwiftPlus.isNumeric(""))
        #expect(SwiftPlus.isAlphabetic("ABC") && !SwiftPlus.isAlphabetic("a1"))
        #expect(SwiftPlus.isAlphanumeric("A1B2") && !SwiftPlus.isAlphanumeric("A 1"))
        #expect(SwiftPlus.isBlank("   \n") && !SwiftPlus.isBlank("a") && SwiftPlus.isNotEmpty("a"))
        #expect(SwiftPlus.trimmed("  a\n") == "a")
        #expect(SwiftPlus.removingWhitespace("a b\tc") == "abc")
        #expect(SwiftPlus.capitalizedFirst("hello world") == "Hello world")
        #expect(SwiftPlus.words("One Two") == ["One", "Two"])
        #expect(SwiftPlus.reversedWords("One Two") == "Two One")
        #expect(SwiftPlus.firstWord("One Two") == "One" && SwiftPlus.lastWord("One Two") == "Two")
        #expect(SwiftPlus.lines("a\nb\n\nc") == ["a", "b", "", "c"])
        #expect(SwiftPlus.truncated("Hello World", to: 8) == "Hello W…")
        #expect(SwiftPlus.occurrences(of: "aba", in: "abababa") == 2)
        #expect(SwiftPlus.removingPrefix("Bearer ", from: "Bearer tok") == "tok")
        #expect(SwiftPlus.removingSuffix(".swift", from: "file.swift") == "file")
        #expect(SwiftPlus.toInt("42") == 42 && SwiftPlus.toInt("٢") == nil)
        #expect(SwiftPlus.toDouble("3.5") == 3.5)
        #expect(SwiftPlus.toBool("yes") == true && SwiftPlus.toBool("NO") == false && SwiftPlus.toBool("maybe") == nil)
        #expect(SwiftPlus.nilIfEmpty("") == nil && SwiftPlus.nilIfBlank("  ") == nil)
        #expect(SwiftPlus.digitsOnly("(123) 456") == "123456")
        #expect(SwiftPlus.isValidEmail("user@example.com") && !SwiftPlus.isValidEmail("bad"))
        #expect(SwiftPlus.isValidURL("https://example.com") && !SwiftPlus.isValidURL("/rel"))
        #expect(SwiftPlus.urlEncoded("a+b&c=d#e?f") == "a%2Bb%26c%3Dd%23e%3Ff")
        #expect(SwiftPlus.base64Decoded(SwiftPlus.base64Encoded("hello")) == "hello")
    }
}

/// `Character` wrapper tests.
extension SwiftPlusTests {
    @Test func character() {
        #expect(SwiftPlus.isVowel("A") && !SwiftPlus.isConsonant("A"))
        #expect(SwiftPlus.isConsonant("B") && !SwiftPlus.isConsonant("é"))
        #expect(SwiftPlus.isDigit("1") && SwiftPlus.isWhitespaceOrNewline("\n"))
        #expect(SwiftPlus.isSpecialCharacter("#"))
        #expect(SwiftPlus.uppercased("ß") == "ß" && SwiftPlus.lowercased("İ") == "i\u{0307}")
        #expect(SwiftPlus.toAscii("0") == 48 && SwiftPlus.toInt("0") == 0 && SwiftPlus.toString("A") == "A")
    }
}

/// `Int` wrapper tests.
extension SwiftPlusTests {
    @Test func int() {
        #expect(SwiftPlus.isEven(0) && SwiftPlus.isOdd(3))
        #expect(SwiftPlus.isPositive(5) && SwiftPlus.isNegative(-5) && SwiftPlus.isZero(0))
        #expect(SwiftPlus.isDivisible(10, by: 5) && !SwiftPlus.isDivisible(10, by: 0))
        #expect(!SwiftPlus.isPrime(1) && SwiftPlus.isPrime(2) && SwiftPlus.isPrime(17) && !SwiftPlus.isPrime(25))
        #expect(SwiftPlus.toBinary(16) == "10000" && SwiftPlus.toHexadecimal(16) == "10" && SwiftPlus.toOctal(16) == "20")
        #expect(SwiftPlus.factorial(5) == 120 && SwiftPlus.factorial(-1) == nil && SwiftPlus.factorial(21) == nil)
        #expect(SwiftPlus.digits(-420) == [4, 2, 0] && SwiftPlus.digitCount(0) == 1)
        #expect(SwiftPlus.gcd(12, 18) == 6 && SwiftPlus.gcd(Int.min, Int.min) == nil)
        #expect(SwiftPlus.lcm(4, 6) == 12 && SwiftPlus.lcm(Int.max, Int.max - 1) == nil)
        #expect(SwiftPlus.absolute(-10) == 10 && SwiftPlus.squared(2) == 4 && SwiftPlus.cubed(3) == 27)
        var n = 0
        SwiftPlus.times(3) { n += 1 }
        #expect(n == 3)
    }
}

/// `Double` wrapper tests.
extension SwiftPlusTests {
    @Test func double() {
        #expect(SwiftPlus.toInt(1.5) == 1 && SwiftPlus.isWhole(3.0) && !SwiftPlus.isWhole(3.14))
        #expect(SwiftPlus.rounded(3.14159, toPlaces: 2) == 3.14)
        #expect(SwiftPlus.log10(1000.0) == 3.0 && SwiftPlus.log10(0.0) == -.infinity)
        #expect(SwiftPlus.isApproximatelyEqual(SwiftPlus.ln(10.0), to: 2.302585092994046))
        #expect(SwiftPlus.isApproximatelyEqual(SwiftPlus.exp(5.0), to: 148.4131591025766))
        #expect(SwiftPlus.absolute(-1.5) == 1.5 && SwiftPlus.squared(2.0) == 4.0 && SwiftPlus.cubed(3.0) == 27.0)
        #expect(SwiftPlus.sine(0.0) == 0.0 && SwiftPlus.cosine(0.0) == 1.0 && SwiftPlus.tangent(0.0) == 0.0)
        #expect(SwiftPlus.isApproximatelyEqual(SwiftPlus.toDegrees(.pi), to: 180.0))
        #expect(SwiftPlus.isApproximatelyEqual(SwiftPlus.toRadians(180.0), to: .pi))
    }
}

/// `Bool` wrapper tests.
extension SwiftPlusTests {
    @Test func bool() {
        #expect(SwiftPlus.isTrue(true) && SwiftPlus.isFalse(false) && SwiftPlus.toggled(false))
        #expect(SwiftPlus.toString(true) == "true" && SwiftPlus.asYesNo(false) == "no" && SwiftPlus.toInt(true) == 1)
    }
}

/// `Collection` and `Sequence` wrapper tests.
extension SwiftPlusTests {
    @Test func collection() {
        #expect(SwiftPlus.isNotEmpty([1]))
        #expect(SwiftPlus.safeElement([1, 2], at: 1) == 2 && SwiftPlus.safeElement([1, 2], at: 5) == nil)
        #expect(SwiftPlus.chunked([1, 2, 3, 4, 5], into: 2) == [[1, 2], [3, 4], [5]])
        #expect(SwiftPlus.unique([1, 2, 2, 3, 1]) == [1, 2, 3])
        #expect(SwiftPlus.grouped(["ant", "bat", "ape"]) { $0.first! }["a"] == ["ant", "ape"])
        #expect(SwiftPlus.sum([1, 2, 3, 4]) == 10 && SwiftPlus.average([2.0, 4.0, 6.0]) == 4.0)
    }
}

/// `Optional` wrapper tests.
extension SwiftPlusTests {
    @Test func optional() throws {
        enum SampleError: Error { case missing }
        let nilInt: Int? = nil
        let nilStr: String? = nil
        let nilArr: [Int]? = nil
        #expect(SwiftPlus.isNil(nilInt) && SwiftPlus.isNotNil(Int?(7)) && SwiftPlus.or(nilInt, 42) == 42)
        #expect(SwiftPlus.orEmpty(nilStr) == "" && SwiftPlus.isNilOrBlank(nilStr) && SwiftPlus.isNilOrEmpty(nilArr))
        #expect(try SwiftPlus.orThrow(Int?(7), SampleError.missing) == 7)
        #expect(throws: SampleError.self) { _ = try SwiftPlus.orThrow(nilInt, SampleError.missing) }
    }
}

/// `Comparable` wrapper tests.
extension SwiftPlusTests {
    @Test func comparable() {
        #expect(SwiftPlus.clamped(15, to: 0 ... 10) == 10 && SwiftPlus.clamped(-5, to: 0 ... 10) == 0)
        #expect(SwiftPlus.isBetween(5, 0, and: 10) && !SwiftPlus.isBetween(11, 0, and: 10))
    }
}

/// `Date` wrapper tests.
extension SwiftPlusTests {
    @Test func date() {
        let now = Date()
        #expect(SwiftPlus.isToday(now))
        #expect(SwiftPlus.isYesterday(SwiftPlus.adding(to: now, days: -1)))
        #expect(SwiftPlus.isTomorrow(SwiftPlus.adding(to: now, days: 1)))
        #expect(SwiftPlus.isInPast(SwiftPlus.adding(to: now, hours: -1)))
        #expect(SwiftPlus.isInFuture(SwiftPlus.adding(to: now, minutes: 5)))
        #expect(SwiftPlus.startOfDay(now) <= SwiftPlus.endOfDay(now))
        #expect(SwiftPlus.iso8601String(Date(timeIntervalSince1970: 0)) == "1970-01-01T00:00:00Z")
    }
}

/// `Dictionary` wrapper tests.
extension SwiftPlusTests {
    @Test func dictionary() {
        let dict = ["a": 1, "b": 2]
        #expect(SwiftPlus.hasKey("a", in: dict) && !SwiftPlus.hasKey("c", in: dict))
        #expect(SwiftPlus.merging(dict, with: ["b": 20, "c": 30]) == ["a": 1, "b": 20, "c": 30])
        #expect(SwiftPlus.mapKeys(dict) { $0.uppercased() } == ["A": 1, "B": 2])
    }
}

/// `URL` wrapper tests.
extension SwiftPlusTests {
    @Test func url() throws {
        let url = try #require(URL(string: "https://example.com?q=swift"))
        #expect(SwiftPlus.queryParameters(url) == ["q": "swift"])
        let updated = try #require(SwiftPlus.appending(to: url, queryItem: "page", value: "2"))
        #expect(SwiftPlus.queryParameters(updated)["page"] == "2")
    }
}

/// `Data` wrapper tests.
extension SwiftPlusTests {
    @Test func data() {
        #expect(SwiftPlus.hexString(Data([0xDE, 0xAD, 0xBE, 0xEF])) == "deadbeef")
        #expect(SwiftPlus.utf8String(Data("hi".utf8)) == "hi" && SwiftPlus.utf8String(Data([0xFF])) == nil)
        #expect(SwiftPlus.prettyPrintedJSON(Data(#"{"b":2,"a":1}"#.utf8))?.contains("\"a\" : 1") == true)
    }
}

/// `Result` wrapper tests.
extension SwiftPlusTests {
    @Test func result() {
        enum SampleError: Error, Equatable { case boom }
        let ok: Result<Int, SampleError> = .success(42)
        let err: Result<Int, SampleError> = .failure(.boom)
        #expect(SwiftPlus.isSuccess(ok) && !SwiftPlus.isFailure(ok))
        #expect(SwiftPlus.value(ok) == 42 && SwiftPlus.error(ok) == nil)
        #expect(SwiftPlus.isFailure(err) && !SwiftPlus.isSuccess(err))
        #expect(SwiftPlus.value(err) == nil && SwiftPlus.error(err) == .boom)
    }
}

/// Async wrapper tests.
extension SwiftPlusTests {
    @Test func async() async throws {
        let doubled = await SwiftPlus.asyncMap([1, 2, 3]) { $0 * 2 }
        #expect(doubled == [2, 4, 6])
        let evens: [Int] = await SwiftPlus.asyncCompactMap([1, 2, 3, 4]) { $0.isEven ? $0 : nil }
        #expect(evens == [2, 4])
        try await SwiftPlus.sleep(seconds: 0)
    }
}

/// `Bundle` wrapper tests.
extension SwiftPlusTests {
    @Test func bundle() {
        _ = SwiftPlus.appVersion()
        _ = SwiftPlus.buildNumber()
        _ = SwiftPlus.displayName()
    }
}
