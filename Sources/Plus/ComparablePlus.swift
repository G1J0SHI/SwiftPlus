import Foundation

/// Comparable convenience extensions.
public extension Comparable {
    /// Clamps this value to the given closed range.
    func clamped(to range: ClosedRange<Self>) -> Self {
        min(max(self, range.lowerBound), range.upperBound)
    }

    /// Returns `true` when `lower <= self && self <= upper`.
    func isBetween(_ lower: Self, and upper: Self) -> Bool {
        self >= lower && self <= upper
    }
}
