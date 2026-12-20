# SwiftPlus

![Version](https://img.shields.io/cocoapods/v/SwiftPlus.svg)
![Platform](https://img.shields.io/cocoapods/p/SwiftPlus.svg)
![License](https://img.shields.io/cocoapods/l/SwiftPlus.svg)
![Swift Versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fg1j0shi%2Fswiftplus%2Fbadge%3Ftype%3Dswift-versions)
![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fg1j0shi%2Fswiftplus%2Fbadge%3Ftype%3Dplatforms)
![CI](https://github.com/G1J0SHI/SwiftPlus/actions/workflows/ci.yml/badge.svg)

Lightweight **Swift** (`SwiftPlus`) and **SwiftUI** (`SwiftUIPlus`) extensions.

## Install

### Swift Package Manager

```swift
.package(url: "https://github.com/G1J0SHI/SwiftPlus.git", from: "<latest-version>")
```

### CocoaPods

```ruby
pod 'SwiftPlus'         # Core only
pod 'SwiftPlus/SwiftUI' # Core + SwiftUIPlus
```

## Usage

```swift
import SwiftPlus

"  hello world  ".trimmed.firstWord                // "hello"
"Bearer token".removingPrefix("Bearer ")           // "token"
"user@example.com".isValidEmail                    // true
21.factorial                                       // nil (overflow-safe)
[1, 2, 2, 3].unique()                              // [1, 2, 3]
[1, 2, 3, 4, 5].chunked(into: 2)                   // [[1, 2], [3, 4], [5]]
Date().adding(days: 1).isTomorrow                  // true
URL(string: "https://example.com?q=swift")!.queryParameters // ["q": "swift"]
Data([0xDE, 0xAD, 0xBE, 0xEF]).hexString           // "deadbeef"
Bundle.main.appVersion                             // "1.0.0"
```

```swift
import SwiftUIPlus

Color(hex: "#FF6600")                              // Color
Image(systemName: "star").square(24)               // resizes & fits
Text("Hi")
    .onFirstAppear { /* load once */ }
    .fillWidth(alignment: .leading)
    .overlayBorder(.secondary, width: 1, cornerRadius: 8)
```
