#if canImport(Darwin)
    import Darwin
#elseif canImport(Glibc)
    import Glibc
#elseif canImport(Musl)
    import Musl
#endif

private func mathLog10(_ x: Double) -> Double { log10(x) }
private func mathExp(_ x: Double) -> Double { exp(x) }

/// Floating-point convenience extensions.
public extension Double {
    /// Truncates this value to an `Int`.
    var toInt: Int { Int(self) }

    /// Natural logarithm (ln x).
    var ln: Double { log(self) }

    /// Base-10 logarithm (log₁₀ x).
    var log10: Double { mathLog10(self) }

    /// Natural exponential (eˣ).
    var exp: Double { mathExp(self) }

    /// Magnitude (absolute value).
    var absolute: Double { Swift.abs(self) }

    /// Square (x²).
    var squared: Double { self * self }

    /// Cube (x³).
    var cubed: Double { self * self * self }

    /// Sine of this angle in radians.
    var sine: Double { sin(self) }

    /// Cosine of this angle in radians.
    var cosine: Double { cos(self) }

    /// Tangent of this angle in radians.
    var tangent: Double { tan(self) }
}
