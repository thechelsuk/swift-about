import Foundation
import SwiftUI
import Testing
@testable import AboutKit

@MainActor
@Suite("What's drawn")
struct AboutViewTests {
    private let links = [AboutLink("Website", symbol: "globe", url: URL(string: "https://opmlman.thechels.uk")!),
                         AboutLink("Privacy Policy", symbol: "hand.raised", url: URL(string: "https://privacy.thechels.uk/")!)]

    private func height(_ view: some View, width: CGFloat = 320) throws -> Int {
        let renderer = ImageRenderer(content: view.frame(width: width))
        return try #require(renderer.cgImage).height
    }

    @Test func linksKeepWhatTheAppGives() {
        #expect(links.map(\.title) == ["Website", "Privacy Policy"])
        #expect(links.map(\.symbol) == ["globe", "hand.raised"])
        #expect(links[1].url.absoluteString == "https://privacy.thechels.uk/")
    }

    @Test func drawsARowPerLink() throws {
        let one = try height(VStack { AboutSection(links: [links[0]]) })
        let two = try height(VStack { AboutSection(links: links) })
        #expect(two > one)
    }

    @Test func drawsTwoOtherApps() throws {
        let named = try height(VStack { OtherAppsSection(.hiyd, .tomoz) }, width: 600)
        let unnamed = try height(VStack { OtherAppsSection() }, width: 600)
        let three = try height(VStack { OtherAppsSection(.hiyd, .tomoz, .engMan) }, width: 600)
        #expect(named == unnamed)
        #expect(named == three)
    }

    @Test(arguments: OtherApp.all)
    func aLongNameIsNeverCutShort(app: OtherApp) throws {
        let wide = try height(VStack { OtherAppsSection(app) }, width: 600)
        #expect(try height(VStack { OtherAppsSection(app) }, width: 200) > wide)
    }

    @Test func theFootersHeartTakesTheTint() throws {
        let red = try redPixels(MadeWithFooter().tint(Color(.sRGB, red: 1, green: 0, blue: 0)))
        let green = try redPixels(MadeWithFooter().tint(Color(.sRGB, red: 0, green: 1, blue: 0)))
        #expect(red > 50)
        #expect(green == 0)
    }

    @Test func theFooterSaysWhoMadeIt() {
        #expect(MadeWithFooter.before == "Made with")
        #expect(MadeWithFooter.after == "in the UK by thechelsuk")
    }

    private func redPixels(_ view: some View) throws -> Int {
        let renderer = ImageRenderer(content: view)
        renderer.scale = 3
        let image = try #require(renderer.cgImage)
        var bytes = [UInt8](repeating: 0, count: image.width * image.height * 4)
        let context = try #require(CGContext(data: &bytes, width: image.width, height: image.height, bitsPerComponent: 8,
                                             bytesPerRow: image.width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
                                             bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue))
        context.draw(image, in: CGRect(x: 0, y: 0, width: image.width, height: image.height))
        return stride(from: 0, to: bytes.count, by: 4).count { bytes[$0] > 200 && bytes[$0 + 1] < 60 && bytes[$0 + 2] < 60 }
    }
}
