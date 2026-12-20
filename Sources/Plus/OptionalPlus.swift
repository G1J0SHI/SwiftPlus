import Foundation

/// Optional convenience extensions.
public extension Optional {
    /// Returns `true` when this optional is `nil`.
    var isNil: Bool {
        self == nil
    }

    /// Returns `true` when this optional contains a value.
    var isNotNil: Bool {
        self != nil
    }

    /// Returns the wrapped value if present, or evaluates and returns `defaultValue`.
    func or(_ defaultValue: @autoclosure () -> Wrapped) -> Wrapped {
        self ?? defaultValue()
    }

    /// Unwraps the optional or throws `error` when `nil`.
    func orThrow(_ error: @autoclosure () -> any Error) throws -> Wrapped {
        guard let self else { throw error() }
        return self
    }
}

public extension Optional where Wrapped == String {
    /// Returns the wrapped string, or `""` when `nil`.
    var orEmpty: String {
        self ?? ""
    }

    /// Returns `true` when `nil`, empty, or whitespace-only.
    var isNilOrBlank: Bool {
        self?.isBlank ?? true
    }
}

public extension Optional where Wrapped: Collection {
    /// Returns `true` when `nil` or empty.
    var isNilOrEmpty: Bool {
        self?.isEmpty ?? true
    }
}
