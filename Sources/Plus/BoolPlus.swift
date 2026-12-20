/// Boolean convenience extensions.
public extension Bool {
    /// Returns `true` when this value is `true`.
    var isTrue: Bool { self }

    /// Returns `true` when this value is `false`.
    var isFalse: Bool { !self }

    /// Returns the negated value without mutating `self`.
    var toggled: Bool { !self }

    /// Returns `"true"` or `"false"`.
    var toString: String { self ? "true" : "false" }

    /// Returns `1` for `true` and `0` for `false`.
    var toInt: Int { self ? 1 : 0 }
}
