import Foundation

/// Data convenience extensions.
public extension Data {
    /// Lowercase hexadecimal string representation (useful for tokens and checksums).
    var hexString: String {
        map { $0 < 16 ? "0" + String($0, radix: 16) : String($0, radix: 16) }.joined()
    }

    /// Decodes this data as a UTF-8 string, or returns `nil` if invalid UTF-8.
    var utf8String: String? {
        String(data: self, encoding: .utf8)
    }

    /// Pretty-printed JSON string with sorted keys, or `nil` when the data is not valid JSON.
    var prettyPrintedJSON: String? {
        guard let object = try? JSONSerialization.jsonObject(with: self),
              let formatted = try? JSONSerialization.data(withJSONObject: object, options: [.prettyPrinted, .sortedKeys])
        else {
            return nil
        }
        return String(data: formatted, encoding: .utf8)
    }
}
