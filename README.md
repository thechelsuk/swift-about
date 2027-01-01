# swift-about

The About part of Settings shared by thechelsuk's apps, for iOS, iPadOS and macOS: links, "More from thechelsuk" and the footer.

## Use

Add `https://github.com/thechelsuk/swift-about` to the app in Xcode, then `import AboutKit`.

```swift
Form {
    OtherAppsSection()
    AboutSection(links: [
        AboutLink("Website", symbol: "globe", url: website),
        AboutLink("Privacy Policy", symbol: "hand.raised", url: privacyPolicy),
    ])
}
```

- `OtherAppsSection` lists the other apps and leaves out the one it's in.
- `AboutSection` shows the links the app gives it, then the footer.
- `MadeWithFooter` is the footer on its own.

## Add an app to the list

1. Add its icon to `Sources/AboutKit/Icons.xcassets`, 180 pixels square.
2. Add it to `OtherApp.all`, with its bundle identifier, name and App Store link.
3. Run the tests, then release a new version.

Each app shows the new list once it's updated to that version and released.

## Test

```sh
swift test
```
