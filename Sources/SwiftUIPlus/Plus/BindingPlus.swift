import SwiftUI

/// Binding convenience extensions.
public extension Binding {
    /// Projects an optional binding to `Binding<Bool>`, clearing to `nil` when set to `false`.
    func isPresent<T: Sendable>() -> Binding<Bool> where Value == T? {
        Binding<Bool>(
            get: { self.wrappedValue != nil },
            set: { if !$0 { self.wrappedValue = nil } }
        )
    }

    /// Provides a non-optional binding using `defaultValue` when the wrapped value is `nil`.
    func or<T: Sendable>(_ defaultValue: T) -> Binding<T> where Value == T? {
        Binding<T>(
            get: { self.wrappedValue ?? defaultValue },
            set: { self.wrappedValue = $0 }
        )
    }

    /// Invokes `handler` whenever the binding's value is written.
    func onChange(_ handler: @escaping @Sendable (Value) -> Void) -> Binding<Value> where Value: Sendable {
        Binding<Value>(
            get: { self.wrappedValue },
            set: { newValue in
                self.wrappedValue = newValue
                handler(newValue)
            }
        )
    }
}
