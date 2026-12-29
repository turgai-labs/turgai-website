// swift-tools-version: 6.4
import PackageDescription

// Turgai's website, https://turg.ai: what builds it. and what draws its stories and films Turgai.
let package = Package(
    name: "TurgaiWebsite",
    platforms: [.macOS("27.0")],
    products: [
        .executable(name: "Website", targets: ["Website"]),
        .executable(name: "Motion", targets: ["Motion"]),
    ],
    dependencies: [
        // What Turgai looks like: its brand's stylesheet and its mark.
        // At a commit, as Turgai follows some of what it's built on by branch.
        .package(url: "https://github.com/turgai-labs/turgai.git", revision: "9daedff8f0de06cef6e4f15c92f995764ec03d36"),
        .package(url: "https://github.com/turgai-labs/blink.git", exact: "0.1.0"),
        .package(url: "https://github.com/elementary-swift/elementary.git", from: "0.9.0"),
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.5.0"),
    ],
    targets: [
        // Writes the site into `Website`, which is what's deployed. Run it from the repository's root.
        .executableTarget(
            name: "Website",
            dependencies: [
                .product(name: "TurgaiBrand", package: "turgai"),
                .product(name: "BlinkWeb", package: "blink"),
                .product(name: "Elementary", package: "elementary"),
            ],
            resources: [
                .process("Resources")
            ]
        ),
        // Draws the stories of the pages and films Turgai. `Inspect` looks at a finished film's text for what would
        // trip whoever watches it: it only reads compositions.
        .executableTarget(
            name: "Motion",
            dependencies: [
                .product(name: "BlinkWeb", package: "blink"),
                .product(name: "BlinkCoreText", package: "blink"),
                .product(name: "BlinkVideo", package: "blink"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            exclude: ["Geist", "Archivo", "mix-film.py"]
        ),
    ])
