// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "SwiftPlus",
    platforms: [
        .iOS(.v26),
        .macOS(.v26),
        .tvOS(.v26),
        .watchOS(.v26),
        .visionOS(.v26),
        .macCatalyst(.v26),
    ],
    products: [
        .library(
            name: "SwiftPlus",
            targets: ["SwiftPlus"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.5.0"),
    ],
    targets: [
        .target(
            name: "SwiftPlus"
        ),
        .testTarget(
            name: "SwiftPlusTests",
            dependencies: ["SwiftPlus"]
        ),
    ]
)
