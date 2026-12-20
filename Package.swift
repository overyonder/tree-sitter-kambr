// swift-tools-version:5.3

import PackageDescription

let sources = ["src/parser.c", "src/scanner.c"]

let package = Package(
    name: "TreeSitterKambr",
    products: [
        .library(name: "TreeSitterKambr", targets: ["TreeSitterKambr"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterKambr",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterKambrTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterKambr",
            ],
            path: "bindings/swift/TreeSitterKambrTests"
        )
    ],
    cLanguageStandard: .c11
)
