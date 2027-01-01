import Foundation

public struct OtherApp: Identifiable, Equatable, Sendable {
    public let id: String
    public let name: String
    public let url: URL
    let icon: String

    private init(_ id: String, _ name: String, _ page: String, icon: String) {
        self.id = id
        self.name = name
        self.url = URL(string: "https://apps.apple.com/gb/app/\(page)")!
        self.icon = icon
    }

    public static let engMan = OtherApp("TheChelsUK.EngMan", "EngMan: EM Coaching Cards",
        "engman-em-coaching-cards/id6747295473", icon: "EngManIcon")
    public static let hiyd = OtherApp("TheChelsUK.Hiyd", "Hiyd: Markdown Posts to GitHub",
        "hiyd-markdown-posts-to-github/id6746853559", icon: "HiydIcon")
    public static let lansdownFoundry = OtherApp("TheChelsUK.LansdownFoundry", "Lansdown Foundry: Make Fonts",
        "lansdown-foundry-make-fonts/id6817508991", icon: "LansdownFoundryIcon")
    public static let mltply = OtherApp("TheChelsUK.Mltply", "Mltply: Math Quiz for Kids",
        "mltply-math-quiz-for-kids/id6747147316", icon: "MltplyIcon")
    public static let nuchronic = OtherApp("TheChelsUK.Nuchronic", "Nuchronic: Energy & Symptoms",
        "nuchronic-energy-symptoms/id6817007686", icon: "NuchronicIcon")
    public static let opmlMan = OtherApp("com.uk.thechels.opmlman", "OPMLMan: Feeds Manager",
        "opmlman-feeds-manager/id6832117624", icon: "OPMLManIcon")
    public static let opiuml = OtherApp("com.uk.thechels.opiuml", "Opiuml: Podcast Player",
        "opiuml-podcast-player/id6823693348", icon: "OpiumlIcon")
    public static let shortKeys = OtherApp("TheChelsUK.ShortKeys", "ShortKeys: Text Expansion",
        "shortkeys-text-expansion/id6755919256", icon: "ShortKeysIcon")
    public static let stickerPack = OtherApp("TheChelsUK.Sticker-Pack", "thechelsuk - Sticker Pack",
        "thechelsuk-sticker-pack/id6756540286", icon: "StickerPackIcon")
    public static let tomoz = OtherApp("TheChelsUK.Tomoz", "Tomoz: Tomorrow's Schedule",
        "tomoz-tomorrows-schedule/id6748755747", icon: "TomozIcon")
    public static let unsettled = OtherApp("TheChelsUK.Unsettled", "Unsettled: Impossible Escape",
        "unsettled-impossible-escape/id6819058615", icon: "UnsettledIcon")

    public static let all = [engMan, hiyd, lansdownFoundry, mltply, nuchronic, opmlMan, opiuml, shortKeys, stickerPack,
                             tomoz, unsettled]

    public static let allApps = URL(string: "https://thechels.uk/projects")!

    static func shown(_ picks: [OtherApp], in appID: String?) -> [OtherApp] {
        var shown: [OtherApp] = []
        for app in picks + [opiuml, shortKeys] + all
        where shown.count < 2 && !shown.contains(app) && app.id.caseInsensitiveCompare(appID ?? "") != .orderedSame {
            shown.append(app)
        }
        return shown
    }
}
