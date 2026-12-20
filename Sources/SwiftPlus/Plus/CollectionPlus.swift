import Foundation

/// Collection and sequence convenience extensions.
public extension Collection {
    /// Returns `true` when the collection contains at least one element.
    var isNotEmpty: Bool {
        !isEmpty
    }

    /// Returns the element at `index` when within bounds, or `nil`.
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }

    /// Splits the collection into chunks of up to `size` elements (`[]` when `size <= 0`).
    func chunked(into size: Int) -> [[Element]] {
        guard size > 0, !isEmpty else { return [] }
        var result: [[Element]] = []
        var chunk: [Element] = []
        chunk.reserveCapacity(size)

        for element in self {
            chunk.append(element)
            if chunk.count == size {
                result.append(chunk)
                chunk = []
                chunk.reserveCapacity(size)
            }
        }
        if !chunk.isEmpty {
            result.append(chunk)
        }
        return result
    }
}

/// Sequence convenience extensions for hashable elements.
public extension Sequence where Element: Hashable {
    /// Returns elements with duplicates removed, preserving first-seen order.
    func unique() -> [Element] {
        var seen: Set<Element> = []
        return filter { seen.insert($0).inserted }
    }
}

/// Sequence grouping and numeric aggregation extensions.
public extension Sequence {
    /// Groups elements into a dictionary keyed by the closure result.
    func grouped<Key: Hashable>(by keyForElement: (Element) -> Key) -> [Key: [Element]] {
        Dictionary(grouping: self, by: keyForElement)
    }
}

public extension Sequence where Element: AdditiveArithmetic {
    /// Sum of all elements, or `.zero` when empty.
    var sum: Element {
        reduce(.zero, +)
    }
}

public extension Collection where Element: BinaryFloatingPoint {
    /// Arithmetic mean of all elements, or `nil` when empty.
    var average: Element? {
        isEmpty ? nil : sum / Element(count)
    }
}
