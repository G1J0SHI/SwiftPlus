import Foundation

/// Bundle metadata convenience extensions.
public extension Bundle {
    /// Marketing version (`CFBundleShortVersionString`), or `nil`.
    var appVersion: String? {
        object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
    }

    /// Build number (`CFBundleVersion`), or `nil`.
    var buildNumber: String? {
        object(forInfoDictionaryKey: "CFBundleVersion") as? String
    }

    /// Display name (`CFBundleDisplayName` falling back to `CFBundleName`), or `nil`.
    var displayName: String? {
        (object(forInfoDictionaryKey: "CFBundleDisplayName") as? String)
            ?? (object(forInfoDictionaryKey: "CFBundleName") as? String)
    }
}
