/// Integer convenience extensions.
public extension Int {
    /// Returns `true` when divisible by 2.
    var isEven: Bool { isMultiple(of: 2) }

    /// Returns `true` when not divisible by 2.
    var isOdd: Bool { !isEven }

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

    /// Iterative factorial (n!) for non-negative integers that fit in `Int`.
    var factorial: Int {
        precondition(self >= 0, "factorial is undefined for negative integers")
        if self <= 1 { return 1 }
        return (2 ... self).reduce(1, *)
    }

    /// Magnitude (absolute value).
    var absolute: Int { Swift.abs(self) }

    /// Square (n²).
    var squared: Int { self * self }

    /// Cube (n³).
    var cubed: Int { self * self * self }
}
