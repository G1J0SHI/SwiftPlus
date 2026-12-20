import SwiftUI

/// EdgeInsets convenience initializers.
public extension EdgeInsets {
    /// Creates uniform edge insets with the same value on all four edges.
    init(all value: CGFloat) {
        self.init(top: value, leading: value, bottom: value, trailing: value)
    }

    /// Creates symmetric edge insets from horizontal and vertical values.
    init(horizontal: CGFloat = 0, vertical: CGFloat = 0) {
        self.init(top: vertical, leading: horizontal, bottom: vertical, trailing: horizontal)
    }
}

/// CGSize convenience extensions.
public extension CGSize {
    /// Creates a square `CGSize` with equal width and height.
    static func square(_ side: CGFloat) -> CGSize {
        CGSize(width: side, height: side)
    }

    /// Width-to-height aspect ratio, or `nil` when height is zero.
    var aspectRatio: CGFloat? {
        guard height != 0 else { return nil }
        return width / height
    }

    /// Returns a copy with both dimensions multiplied by `factor`.
    func scaled(by factor: CGFloat) -> CGSize {
        CGSize(width: width * factor, height: height * factor)
    }
}
