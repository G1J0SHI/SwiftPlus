import SwiftUI

/// Namespace exposing static wrappers for `SwiftUIPlus` extensions.
public enum SwiftUIPlus {
    /// Current semantic version of `SwiftUIPlus`.
    public static let version = "2.0.0"
}

/// Static `Color` extension wrappers.
public extension SwiftUIPlus {
    static func color(hex: String) -> Color? { Color(hex: hex) }
    static var randomColor: Color { .random }
    static func hexString(_ color: Color, includeAlpha: Bool = false) -> String {
        color.hexString(includeAlpha: includeAlpha)
    }
}

/// Static `Binding` extension wrappers.
public extension SwiftUIPlus {
    static func isPresent<T: Sendable>(_ binding: Binding<T?>) -> Binding<Bool> { binding.isPresent() }
    static func or<T: Sendable>(_ binding: Binding<T?>, _ defaultValue: T) -> Binding<T> { binding.or(defaultValue) }
    static func onChange<T: Sendable>(_ binding: Binding<T>, _ handler: @escaping @Sendable (T) -> Void) -> Binding<T> {
        binding.onChange(handler)
    }
}

/// Static geometry extension wrappers.
public extension SwiftUIPlus {
    static func edgeInsets(all value: CGFloat) -> EdgeInsets { EdgeInsets(all: value) }
    static func edgeInsets(horizontal: CGFloat = 0, vertical: CGFloat = 0) -> EdgeInsets {
        EdgeInsets(horizontal: horizontal, vertical: vertical)
    }

    static func squareSize(_ side: CGFloat) -> CGSize { CGSize.square(side) }
    static func aspectRatio(of size: CGSize) -> CGFloat? { size.aspectRatio }
    static func scaled(_ size: CGSize, by factor: CGFloat) -> CGSize { size.scaled(by: factor) }
}
