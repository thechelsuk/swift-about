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
3. Run the tests, then [release a new version](#release).

An app can show it once it's updated to that version and released.

## Test

```sh
swift test
```

The same tests run before every commit, and a failure stops it. Turn that on once in each new clone:

```sh
git config core.hooksPath .githooks
```

## Release

GitHub doesn't run the tests, so run them on an iOS simulator first:

```sh
xcodebuild test -scheme swift-about -destination "platform=iOS Simulator,name=iPhone 18 Pro"
```

Then push a commit to `main` whose subject starts with one of these. If you push several commits together, it must be the last one.

| Subject | From 1.0.1 to | For |
|---|---|---|
| `release(patch): …` | `v1.0.2` | Fixes |
| `release(minor): …` | `v1.1.0` | New features |
| `release(major): …` | `v2.0.0` | Changes that break apps using the package |

GitHub creates the tag and the release, with notes made from the commit subjects since the last release. Other commits never release.

Tags start with a `v`, apart from 1.0.0 and 1.0.1. In an app, pin the version without it, such as 1.0.2: Xcode ignores the `v`. Each app stays on its version until you change it there.
