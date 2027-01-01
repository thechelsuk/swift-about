import SwiftUI

public struct AboutLink: Identifiable, Equatable, Sendable {
    public var id: URL { url }
    public let title: String
    public let symbol: String
    public let url: URL

    public init(_ title: String, symbol: String, url: URL) {
        self.title = title
        self.symbol = symbol
        self.url = url
    }
}

public struct AboutSection: View {
    private let links: [AboutLink]

    public init(links: [AboutLink]) { self.links = links }

    public var body: some View {
        Section {
            ForEach(links) { link in
                Link(destination: link.url) {
                    HStack {
                        Label(link.title, systemImage: link.symbol)
                        Spacer()
                        LeavesAppSymbol()
                    }
                }
            }
        } header: {
            Text(verbatim: "About")
        } footer: {
            MadeWithFooter().font(.footnote).padding(.top, 8)
        }
    }
}

public struct OtherAppsSection: View {
    private let apps: [OtherApp]

    public init(appID: String? = Bundle.main.bundleIdentifier) { self.init(apps: OtherApp.list(for: appID)) }

    init(apps: [OtherApp]) { self.apps = apps }

    public var body: some View {
        if !apps.isEmpty {
            Section {
                ForEach(apps) { app in
                    Link(destination: app.url) {
                        HStack(spacing: 12) {
                            AppIcon(name: app.icon)
                            Text(verbatim: app.name).foregroundStyle(Color.primary)
                            Spacer()
                            LeavesAppSymbol()
                        }
                    }
                }
            } header: {
                Text(verbatim: "More from thechelsuk")
            } footer: {
                Link(destination: OtherApp.allApps) { Text(verbatim: "Other Apps") }
                    .font(.footnote)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

public struct MadeWithFooter: View {
    static let before = "Made with"
    static let after = "in the UK by thechelsuk"

    public init() {}

    public var body: some View {
        HStack(spacing: 4) {
            Text(verbatim: Self.before)
            Image(systemName: "heart.fill").foregroundStyle(.tint).accessibilityLabel(Text(verbatim: "love"))
            Text(verbatim: Self.after)
        }
    }
}

private struct AppIcon: View {
    let name: String
    private let shape = RoundedRectangle(cornerRadius: 6.5, style: .continuous)

    var body: some View {
        Image(name, bundle: .module)
            .resizable()
            .scaledToFill()
            .frame(width: 29, height: 29)
            .clipShape(shape)
            .overlay(shape.strokeBorder(Color.primary.opacity(0.12), lineWidth: 0.5))
            .accessibilityHidden(true)
    }
}

private struct LeavesAppSymbol: View {
    var body: some View {
        Image(systemName: "arrow.up.right.square").font(.caption).foregroundStyle(Color.secondary)
    }
}
