import Foundation

/// Result convenience extensions.
public extension Result {
    /// Returns the success value, or `nil` when this result is a failure.
    var value: Success? {
        guard case let .success(success) = self else { return nil }
        return success
    }

    /// Returns the failure error, or `nil` when this result is a success.
    var error: Failure? {
        guard case let .failure(failure) = self else { return nil }
        return failure
    }

    /// Returns `true` when this result is `.success`.
    var isSuccess: Bool {
        if case .success = self { return true }
        return false
    }

    /// Returns `true` when this result is `.failure`.
    var isFailure: Bool {
        !isSuccess
    }
}
