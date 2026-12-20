import Foundation

/// Dictionary convenience extensions.
public extension Dictionary {
    /// Returns `true` when the dictionary contains a value for `key`.
    func hasKey(_ key: Key) -> Bool {
        self[key] != nil
    }

    /// Returns a new dictionary merged with `other`, preferring values from `other` on key conflicts.
    func merging(with other: [Key: Value]) -> [Key: Value] {
        merging(other) { _, new in new }
    }

    /// Returns a dictionary with keys transformed, keeping the last value on conflicts.
    func mapKeys<T: Hashable>(_ transform: (Key) -> T) -> [T: Value] {
        [T: Value](
            map { (transform($0.key), $0.value) },
            uniquingKeysWith: { _, new in new }
        )
    }
}
