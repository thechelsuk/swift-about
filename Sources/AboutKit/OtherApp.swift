import Foundation

public struct OtherApp: Identifiable, Equatable, Sendable {
    public let id: String
    public let name: String
    public let url: URL
    let icon: String

    public static let all = [
        OtherApp(id: "com.uk.thechels.opiuml", name: "Opiuml: Podcast Player",
                 url: URL(string: "https://apps.apple.com/gb/app/opiuml-podcast-player/id6823693348")!, icon: "OpiumlIcon"),
        OtherApp(id: "TheChelsUK.ShortKeys", name: "ShortKeys: Text Expansion",
                 url: URL(string: "https://apps.apple.com/gb/app/shortkeys-text-expansion/id6755919256")!, icon: "ShortKeysIcon"),
    ]

    public static let allApps = URL(string: "https://thechels.uk/projects")!

    public static func list(for appID: String?) -> [OtherApp] {
        all.filter { $0.id.caseInsensitiveCompare(appID ?? "") != .orderedSame }
    }
}
