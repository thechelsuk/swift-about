import Foundation
import SwiftUI
import Testing
@testable import AboutKit

@Suite("The list of other apps")
struct OtherAppTests {
    @Test func listsEveryAppElsewhere() {
        #expect(OtherApp.list(for: "TheChelsUK.OPMLMan") == OtherApp.all)
        #expect(OtherApp.list(for: nil) == OtherApp.all)
    }

    @Test(arguments: OtherApp.all)
    func anAppLeavesItselfOut(app: OtherApp) {
        let list = OtherApp.list(for: app.id)
        #expect(!list.contains(app))
        #expect(list.count == OtherApp.all.count - 1)
        #expect(OtherApp.list(for: app.id.uppercased()) == list)
    }

    @Test func aSimilarIdentifierIsNotTheApp() {
        #expect(OtherApp.list(for: "TheChelsUK.ShortKeysTests") == OtherApp.all)
    }

    @Test func everyAppIsListedOnce() {
        #expect(!OtherApp.all.isEmpty)
        #expect(Set(OtherApp.all.map(\.id)).count == OtherApp.all.count)
        #expect(Set(OtherApp.all.map(\.url)).count == OtherApp.all.count)
        #expect(Set(OtherApp.all.map(\.icon)).count == OtherApp.all.count)
    }

    @Test(arguments: OtherApp.all)
    func linksToTheAppStore(app: OtherApp) {
        #expect(app.url.scheme == "https")
        #expect(app.url.host() == "apps.apple.com")
        #expect(app.url.lastPathComponent.wholeMatch(of: /id\d{9,10}/) != nil)
        #expect(!app.name.isEmpty)
    }

    @Test(arguments: OtherApp.all)
    func hasItsIcon(app: OtherApp) {
        #if canImport(UIKit)
        #expect(UIImage(named: app.icon, in: .module, with: nil) != nil)
        #else
        #expect(Bundle.module.image(forResource: app.icon) != nil)
        #endif
    }

    @Test func aMissingIconIsNoticed() {
        #if canImport(UIKit)
        #expect(UIImage(named: "NoSuchIcon", in: .module, with: nil) == nil)
        #else
        #expect(Bundle.module.image(forResource: "NoSuchIcon") == nil)
        #endif
    }

    @Test func allAppsPage() {
        #expect(OtherApp.allApps.absoluteString == "https://thechels.uk/projects")
    }
}
