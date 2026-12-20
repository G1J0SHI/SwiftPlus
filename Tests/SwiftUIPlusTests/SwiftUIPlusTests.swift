import SwiftUI
@testable import SwiftUIPlus
import Testing

struct SwiftUIPlusTests {
    @Test func version() {
        #expect(SwiftUIPlus.version == "2.0.0")
    }
}

/// `Color` wrapper tests.
extension SwiftUIPlusTests {
    @Test func color() {
        let color = SwiftUIPlus.color(hex: "#FF6600")
        #expect(color != nil)
        #expect(color.map { SwiftUIPlus.hexString($0) } == "#FF6600")
        #expect(SwiftUIPlus.color(hex: "0F8").map { SwiftUIPlus.hexString($0) } == "#00FF88")
        #expect(SwiftUIPlus.color(hex: "#FF660080").map { SwiftUIPlus.hexString($0, includeAlpha: true) } == "#FF660080")
        #expect(SwiftUIPlus.color(hex: "invalid") == nil)
        #expect(SwiftUIPlus.hexString(SwiftUIPlus.randomColor).hasPrefix("#"))
    }
}

/// `Binding` wrapper tests.
extension SwiftUIPlusTests {
    @Test func binding() {
        final class Box<T>: @unchecked Sendable {
            var value: T
            init(_ value: T) { self.value = value }
        }

        let optionalBox = Box<String?>("hi")
        let optionalBinding = Binding<String?>(get: { optionalBox.value }, set: { optionalBox.value = $0 })

        let present = SwiftUIPlus.isPresent(optionalBinding)
        #expect(present.wrappedValue)
        present.wrappedValue = false
        #expect(optionalBox.value == nil)

        let defaulted = SwiftUIPlus.or(optionalBinding, "fallback")
        #expect(defaulted.wrappedValue == "fallback")
        defaulted.wrappedValue = "updated"
        #expect(optionalBox.value == "updated")

        let observed = Box<String?>(nil)
        let tracked = SwiftUIPlus.onChange(optionalBinding) { observed.value = $0 }
        tracked.wrappedValue = "next"
        #expect(observed.value == "next")
    }
}

/// Geometry wrapper tests.
extension SwiftUIPlusTests {
    @Test func geometry() {
        let all = SwiftUIPlus.edgeInsets(all: 12)
        #expect(all == EdgeInsets(top: 12, leading: 12, bottom: 12, trailing: 12))

        let sym = SwiftUIPlus.edgeInsets(horizontal: 16, vertical: 8)
        #expect(sym == EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))

        let square = SwiftUIPlus.squareSize(24)
        #expect(square == CGSize(width: 24, height: 24))
        #expect(SwiftUIPlus.aspectRatio(of: CGSize(width: 16, height: 8)) == 2.0)
        #expect(SwiftUIPlus.aspectRatio(of: CGSize(width: 10, height: 0)) == nil)
        #expect(SwiftUIPlus.scaled(CGSize(width: 10, height: 20), by: 2) == CGSize(width: 20, height: 40))
    }
}

/// `View` extension tests.
@MainActor
extension SwiftUIPlusTests {
    @Test func view() {
        _ = Text("Hi")
            .onFirstAppear {}
            .readSize { _ in }
            .readFrame { _ in }
            .frame(square: 40)
            .fillWidth()
            .fillHeight()
            .fillMaxSize()
            .visible(true)
            .overlayBorder(.blue, width: 1, cornerRadius: 8)
    }
}

/// `Image` extension tests.
@MainActor
extension SwiftUIPlusTests {
    @Test func image() {
        _ = Image(systemName: "star").fit(width: 24, height: 24)
        _ = Image(systemName: "star").fill(width: 24, height: 24)
        _ = Image(systemName: "star").square(24)
    }
}
