# SwiftPlus

![Version](https://img.shields.io/cocoapods/v/SwiftPlus.svg)
![Platform](https://img.shields.io/cocoapods/p/SwiftPlus.svg)
![License](https://img.shields.io/cocoapods/l/SwiftPlus.svg)
![Swift Versions](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fg1j0shi%2Fswiftplus%2Fbadge%3Ftype%3Dswift-versions)
![Platforms](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Fg1j0shi%2Fswiftplus%2Fbadge%3Ftype%3Dplatforms)
![CI](https://github.com/G1J0SHI/SwiftPlus/actions/workflows/ci.yml/badge.svg)

Lightweight Swift extensions for `String`, `Character`, `Int`, `Double`, and `Bool`.

## Install

### Swift Package Manager

```swift
.package(url: "https://github.com/G1J0SHI/SwiftPlus.git", from: "<latest-version>")
```

### CocoaPods

```ruby
pod 'SwiftPlus'
```

## Usage

```swift
import SwiftPlus

"  hello world  ".trimmed.firstWord // "hello"
"yes".toBool                        // true
Character("ß").uppercased           // "ß" (safe single-character mapping)
17.isPrime                          // true
1000.0.log10                        // 3.0
false.toggled.toInt                 // 1
```
