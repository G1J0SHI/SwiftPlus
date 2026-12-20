import Foundation

/// Floating-point convenience extensions.
public extension Double {
    /// Truncates to `Int` (traps for `NaN`, infinity, or out-of-range values).
    var toInt: Int { Int(self) }

    /// Returns `true` when this value is finite and has no fractional part.
    var isWhole: Bool {
        isFinite && rounded() == self
    }

    /// Rounds to `places` decimal places using IEEE 754 binary floating-point arithmetic.
    func rounded(toPlaces places: Int) -> Double {
        guard isFinite else { return self }
        guard places > 0 else { return rounded() }
        let factor = Foundation.pow(10.0, Double(places))
        return (self * factor).rounded() / factor
    }

    /// Natural logarithm (ln x). Returns `-infinity` for `0` and `NaN` for negative values.
    var ln: Double { log(self) }

    /// Base-10 logarithm (log₁₀ x). Returns `-infinity` for `0` and `NaN` for negative values.
    var log10: Double { Foundation.log10(self) }

    /// Natural exponential (eˣ).
    var exp: Double { Foundation.exp(self) }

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

    /// Converts radians to degrees.
    var toDegrees: Double { self * 180.0 / .pi }

    /// Converts degrees to radians.
    var toRadians: Double { self * .pi / 180.0 }

    /// Returns `true` when `abs(self - other) <= tolerance`.
    func isApproximatelyEqual(to other: Double, tolerance: Double = 1e-9) -> Bool {
        Swift.abs(self - other) <= tolerance
    }
}
