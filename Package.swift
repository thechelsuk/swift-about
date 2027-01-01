// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "swift-about",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [.library(name: "AboutKit", targets: ["AboutKit"])],
    targets: [
        .target(name: "AboutKit", resources: [.process("Icons.xcassets")]),
        .testTarget(name: "AboutKitTests", dependencies: ["AboutKit"]),
    ]
)
