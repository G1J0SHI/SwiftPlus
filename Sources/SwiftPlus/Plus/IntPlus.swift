import Foundation

/// Integer convenience extensions.
public extension Int {
    /// Returns `true` when divisible by 2.
    var isEven: Bool { isMultiple(of: 2) }

    /// Returns `true` when not divisible by 2.
    var isOdd: Bool { !isEven }

    /// Returns `true` when greater than `0`.
    var isPositive: Bool { self > 0 }

    /// Returns `true` when less than `0`.
    var isNegative: Bool { self < 0 }

    /// Returns `true` when equal to `0`.
    var isZero: Bool { self == 0 }

    /// Returns `true` when evenly divisible by `other`. Returns `false` when `other == 0`.
    func isDivisible(by other: Int) -> Bool {
        guard other != 0 else { return false }
        return isMultiple(of: other)
    }

    /// Returns `true` if this integer is prime.
    var isPrime: Bool {
        if self < 2 { return false }
        if self < 4 { return true }
        if isMultiple(of: 2) || isMultiple(of: 3) { return false }

        var divisor = 5
        while divisor <= self / divisor {
            if isMultiple(of: divisor) || isMultiple(of: divisor + 2) {
                return false
            }
            divisor += 6
        }
        return true
    }

    /// Base-2 string representation.
    var toBinary: String { String(self, radix: 2) }

    /// Base-16 (lowercase) string representation.
    var toHexadecimal: String { String(self, radix: 16) }

    /// Base-8 string representation.
    var toOctal: String { String(self, radix: 8) }

    /// Overflow-safe iterative factorial (n!), or `nil` for negative or overflowing input.
    var factorial: Int? {
        guard self >= 0 else { return nil }
        if self <= 1 { return 1 }
        var result = 1
        for value in 2 ... self {
            let (next, overflow) = result.multipliedReportingOverflow(by: value)
            if overflow { return nil }
            result = next
        }
        return result
    }

    /// Base-10 digits of the integer's magnitude (`[0]` for `0`, safe for `Int.min`).
    var digits: [Int] {
        var value = magnitude
        if value == 0 { return [0] }
        var result: [Int] = []
        while value > 0 {
            result.append(Int(value % 10))
            value /= 10
        }
        return result.reversed()
    }

    /// Number of base-10 digits in the integer's magnitude.
    var digitCount: Int {
        digits.count
    }

    /// Greatest common divisor (non-negative), or `nil` if unrepresentable as `Int`.
    func gcd(with other: Int) -> Int? {
        var a = magnitude
        var b = other.magnitude
        while b != 0 {
            let remainder = a % b
            a = b
            b = remainder
        }
        return Int(exactly: a)
    }

    /// Least common multiple (`0` if either input is `0`), or `nil` on overflow.
    func lcm(with other: Int) -> Int? {
        guard self != 0, other != 0 else { return 0 }
        guard let divisor = gcd(with: other) else { return nil }
        let (product, overflow) = (magnitude / UInt(divisor)).multipliedReportingOverflow(by: other.magnitude)
        guard !overflow else { return nil }
        return Int(exactly: product)
    }

    /// Executes `body` `self` times when `self > 0`.
    func times(_ body: () -> Void) {
        guard self > 0 else { return }
        for _ in 0 ..< self {
            body()
        }
    }

    /// Magnitude (absolute value; traps for `Int.min`).
    var absolute: Int { Swift.abs(self) }

    /// Square (n²). Traps on integer overflow.
    var squared: Int { self * self }

    /// Cube (n³). Traps on integer overflow.
    var cubed: Int { self * self * self }
}
