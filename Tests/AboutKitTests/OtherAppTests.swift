import Foundation
import SwiftUI
import Testing
@testable import AboutKit

@Suite("The list of other apps")
struct OtherAppTests {
    @Test func showsTheTwoTheAppNames() {
        #expect(OtherApp.shown([.hiyd, .tomoz], in: "TheChelsUK.Dasher") == [.hiyd, .tomoz])
        #expect(OtherApp.shown([.tomoz, .hiyd], in: "TheChelsUK.Dasher") == [.tomoz, .hiyd])
    }

    @Test func showsOpiumlAndShortKeysWhenNoneAreNamed() {
        #expect(OtherApp.shown([], in: "TheChelsUK.Dasher") == [.opiuml, .shortKeys])
        #expect(OtherApp.shown([], in: nil) == [.opiuml, .shortKeys])
    }

    @Test func oneNamedAppIsToppedUp() {
        #expect(OtherApp.shown([.hiyd], in: "TheChelsUK.Dasher") == [.hiyd, .opiuml])
        #expect(OtherApp.shown([.opiuml], in: "TheChelsUK.Dasher") == [.opiuml, .shortKeys])
    }

    @Test func extraAndRepeatedNamesAreDropped() {
        #expect(OtherApp.shown([.hiyd, .tomoz, .engMan], in: nil) == [.hiyd, .tomoz])
        #expect(OtherApp.shown([.hiyd, .hiyd], in: nil) == [.hiyd, .opiuml])
    }

    @Test(arguments: OtherApp.all)
    func alwaysTwoAndNeverTheAppItself(app: OtherApp) {
        for picks in [[], [app], [app, .opiuml], [.opiuml, .shortKeys]] {
            for id in [app.id, app.id.uppercased()] {
                let shown = OtherApp.shown(picks, in: id)
                #expect(shown.count == 2)
                #expect(Set(shown.map(\.id)).count == 2)
                #expect(!shown.contains(app))
            }
        }
    }

    @Test func aSimilarIdentifierIsNotTheApp() {
        #expect(OtherApp.shown([.shortKeys, .hiyd], in: "TheChelsUK.ShortKeysTests") == [.shortKeys, .hiyd])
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

    @Test func listsEveryLiveAppInAlphabeticalOrder() {
        #expect(OtherApp.all.map(\.name) == [
            "EngMan: EM Coaching Cards", "Hiyd: Markdown Posts to GitHub", "Lansdown Foundry: Make Fonts",
            "Mltply: Math Quiz for Kids", "Nuchronic: Energy & Symptoms", "OPMLMan: Feeds Manager",
            "Opiuml: Podcast Player", "ShortKeys: Text Expansion", "thechelsuk - Sticker Pack",
            "Tomoz: Tomorrow's Schedule", "Unsettled: Impossible Escape",
        ])
    }

    @Test func allAppsPage() {
        #expect(OtherApp.allApps.absoluteString == "https://thechels.uk/projects")
    }
}
