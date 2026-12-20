import SwiftUI

/// Image sizing convenience extensions.
public extension Image {
    /// Makes the image resizable and scaled to fit within the given dimensions.
    func fit(width: CGFloat? = nil, height: CGFloat? = nil) -> some View {
        resizable()
            .scaledToFit()
            .frame(width: width, height: height)
    }

    /// Makes the image resizable, scaled to fill, and clipped to the given dimensions.
    func fill(width: CGFloat? = nil, height: CGFloat? = nil) -> some View {
        resizable()
            .scaledToFill()
            .frame(width: width, height: height)
            .clipped()
    }

    /// Makes the image resizable and scaled to fit inside a square frame.
    func square(_ size: CGFloat) -> some View {
        fit(width: size, height: size)
    }
}
