# swift-about

The About part of Settings shared by thechelsuk's apps, for iOS, iPadOS and macOS: links, "More from thechelsuk" and the footer.

## Use

Add `https://github.com/thechelsuk/swift-about` to the app in Xcode, then `import AboutKit`.

```swift
Form {
    OtherAppsSection(.opiuml, .hiyd)
    AboutSection(links: [
        AboutLink("Website", symbol: "globe", url: website),
        AboutLink("Privacy Policy", symbol: "hand.raised", url: privacyPolicy),
    ])
}
```

- `OtherAppsSection` shows the two apps it's given, with a link to all of them. It never shows the app it's in, and fills any gap with Opiuml, then ShortKeys, then the rest.
- `AboutSection` shows the links the app gives it, then the footer.
- `MadeWithFooter` is the footer on its own.

## Add an app to the list

1. Add its icon to `Sources/AboutKit/Icons.xcassets`, 180 pixels square.
2. Add it to `OtherApp`, with its bundle identifier, name and App Store page, and to `OtherApp.all`.
3. Run the tests, then release a new version.

An app can show it once it's updated to that version and released.

## Test

```sh
swift test
```
