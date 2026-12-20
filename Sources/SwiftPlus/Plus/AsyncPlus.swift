import Foundation

/// Sequence async transformation extensions.
public extension Sequence {
    /// Sequentially transforms elements with an async throwing closure.
    func asyncMap<T>(_ transform: (Element) async throws -> T) async rethrows -> [T] {
        var results: [T] = []
        for element in self {
            try results.append(await transform(element))
        }
        return results
    }

    /// Sequentially transforms elements with an async throwing closure, skipping `nil` results.
    func asyncCompactMap<T>(_ transform: (Element) async throws -> T?) async rethrows -> [T] {
        var results: [T] = []
        for element in self {
            if let value = try await transform(element) {
                results.append(value)
            }
        }
        return results
    }
}

/// Task sleep convenience extensions.
public extension Task where Success == Never, Failure == Never {
    /// Suspends the current task for the given number of seconds.
    static func sleep(seconds: Double) async throws {
        let clamped = max(0, seconds)
        try await Task.sleep(nanoseconds: UInt64(clamped * 1_000_000_000))
    }
}
