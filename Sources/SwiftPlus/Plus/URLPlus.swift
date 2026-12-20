import Foundation

/// URL convenience extensions.
public extension URL {
    /// Query parameters extracted from the URL (last non-nil value wins on duplicates).
    var queryParameters: [String: String] {
        guard let components = URLComponents(url: self, resolvingAgainstBaseURL: false),
              let items = components.queryItems
        else {
            return [:]
        }
        var result: [String: String] = [:]
        for item in items {
            if let value = item.value {
                result[item.name] = value
            }
        }
        return result
    }

    /// Returns a new URL with the given query item appended, or `nil` if URL construction fails.
    func appending(queryItem name: String, value: String?) -> URL? {
        guard var components = URLComponents(url: self, resolvingAgainstBaseURL: false) else {
            return nil
        }
        var items = components.queryItems ?? []
        items.append(URLQueryItem(name: name, value: value))
        components.queryItems = items
        return components.url
    }
}
