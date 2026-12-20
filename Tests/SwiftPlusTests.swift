@testable import SwiftPlus
import Testing

struct StringPlusTests {
    @Test(arguments: [("123", true), ("0", true), ("12a", false), ("", false)])
    func isNumeric(input: String, expected: Bool) {
        #expect(input.isNumeric == expected)
        #expect(SwiftPlus.isNumeric(input) == expected)
    }

    @Test(arguments: [("ABC", true), ("a1", false), ("", false)])
    func isAlphabetic(input: String, expected: Bool) {
        #expect(input.isAlphabetic == expected)
        #expect(SwiftPlus.isAlphabetic(input) == expected)
    }

    @Test(arguments: [("A1B2C3", true), ("A 1", false), ("", false)])
    func isAlphanumeric(input: String, expected: Bool) {
        #expect(input.isAlphanumeric == expected)
        #expect(SwiftPlus.isAlphanumeric(input) == expected)
    }

    @Test func capitalized() {
        #expect("abc".capitalized == "Abc")
        #expect("helloWorld".capitalized == "HelloWorld")
        #expect("".capitalized == "")
        #expect(SwiftPlus.capitalized("swift") == "Swift")
    }

    @Test func trimmed() {
        #expect("  a\n".trimmed == "a")
        #expect(SwiftPlus.trimmed(" x ") == "x")
    }

    @Test func firstAndLastWord() {
        #expect("Hello World".firstWord == "Hello")
        #expect("Hello World".lastWord == "World")
        #expect("   Hello   World  ".firstWord == "Hello")
        #expect("   Hello   World  ".lastWord == "World")
        #expect("   ".firstWord == nil)
        #expect("".lastWord == nil)
        #expect(SwiftPlus.firstWord("One Two") == "One")
        #expect(SwiftPlus.lastWord("One Two") == "Two")
    }

    @Test func conversions() {
        #expect("123".toInt == 123)
        #expect("abc".toInt == nil)
        #expect("123.5".toDouble == 123.5)
        #expect(" True ".toBool == true)
        #expect("YES".toBool == true)
        #expect("1".toBool == true)
        #expect("false".toBool == false)
        #expect("No".toBool == false)
        #expect("0".toBool == false)
        #expect("maybe".toBool == nil)
    }
}

struct CharacterPlusTests {
    @Test(arguments: [Character("A"), "e", "I", "o", "u"])
    func vowels(char: Character) {
        #expect(char.isVowel)
        #expect(!char.isConsonant)
    }

    @Test func classification() {
        #expect(Character("B").isConsonant)
        #expect(Character("1").isDigit)
        #expect(Character(" ").isWhitespaceOrNewline)
        #expect(Character("\n").isWhitespaceOrNewline)
        #expect(Character("#").isSpecialCharacter)
        #expect(!Character("A").isSpecialCharacter)
    }

    @Test func casingIsCrashSafe() {
        #expect(Character("a").uppercased == "A")
        #expect(Character("A").lowercased == "a")
        #expect(Character("ß").uppercased == "ß")
    }

    @Test func conversions() {
        #expect(Character("0").toAscii == 48)
        #expect(Character("0").toInt == 0)
        #expect(Character("A").toInt == nil)
        #expect(Character("A").toString == "A")
        #expect(SwiftPlus.toAscii("0") == 48)
    }
}

struct IntPlusTests {
    @Test func parity() {
        #expect(0.isEven)
        #expect(!0.isOdd)
        #expect(3.isOdd)
        #expect(!3.isEven)
    }

    @Test(arguments: [(-5, false), (0, false), (1, false), (2, true), (3, true), (4, false), (9, false), (17, true), (25, false), (97, true)])
    func isPrime(value: Int, expected: Bool) {
        #expect(value.isPrime == expected)
    }

    @Test func radices() {
        #expect(16.toBinary == "10000")
        #expect(16.toHexadecimal == "10")
        #expect(16.toOctal == "20")
    }

    @Test func math() {
        #expect(0.factorial == 1)
        #expect(1.factorial == 1)
        #expect(5.factorial == 120)
        #expect((-10).absolute == 10)
        #expect(2.squared == 4)
        #expect(3.cubed == 27)
    }
}

struct DoublePlusTests {
    @Test func conversionsAndPowers() {
        #expect(1.5.toInt == 1)
        #expect((-1.5).absolute == 1.5)
        #expect(2.0.squared == 4.0)
        #expect(3.0.cubed == 27.0)
    }

    @Test func exactLog10AndTranscendentals() {
        #expect(1000.0.log10 == 3.0)
        #expect(abs(10.0.ln - 2.302585092994046) < 1e-12)
        #expect(abs(5.0.exp - 148.4131591025766) < 1e-12)
        #expect(abs(0.0.sine) < 1e-12)
        #expect(abs(0.0.cosine - 1.0) < 1e-12)
        #expect(abs(0.0.tangent) < 1e-12)
    }
}

struct BoolPlusTests {
    @Test func helpers() {
        #expect(true.isTrue)
        #expect(!true.isFalse)
        #expect(false.toggled)
        #expect(true.toString == "true")
        #expect(false.toString == "false")
        #expect(true.toInt == 1)
        #expect(false.toInt == 0)
    }
}
