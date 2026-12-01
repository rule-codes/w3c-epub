// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "w3c-epub",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [

        .library(name: "W3C EPUB Shared", targets: ["W3C EPUB Shared"]),
        .library(name: "W3C EPUB Publications", targets: ["W3C EPUB Publications"]),
        .library(name: "W3C EPUB Content Documents", targets: ["W3C EPUB Content Documents"]),
        .library(name: "W3C EPUB Package Document", targets: ["W3C EPUB Package Document"]),
        .library(name: "W3C EPUB Navigation Document", targets: ["W3C EPUB Navigation Document"]),
        .library(name: "W3C EPUB Fixed Layouts", targets: ["W3C EPUB Fixed Layouts"]),
        .library(
            name: "W3C EPUB Open Container Format",
            targets: ["W3C EPUB Open Container Format"]
        ),

        .library(name: "W3C EPUB", targets: ["W3C EPUB"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/w3c", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601", branch: "main"),
        .package(url: "https://github.com/rule-codes/html-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/css-standard", branch: "main"),

    ],
    targets: [

        .target(
            name: "W3C EPUB Shared",
            dependencies: [
                .product(name: "W3C", package: "w3c"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),

        .target(
            name: "W3C EPUB Publications",
            dependencies: [
                .target(name: "W3C EPUB Shared")
            ]
        ),

        .target(
            name: "W3C EPUB Content Documents",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Publications"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "BCP 47", package: "ietf-bcp-47"),
            ]
        ),

        .target(
            name: "W3C EPUB Package Document",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Publications"),
                .product(name: "BCP 47", package: "ietf-bcp-47"),
                .product(name: "RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "ISO 8601", package: "iso-8601"),
            ]
        ),

        .target(
            name: "W3C EPUB Navigation Document",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Content Documents"),
                .product(name: "RFC 3987", package: "ietf-rfc-3987"),
            ]
        ),

        .target(
            name: "W3C EPUB Fixed Layouts",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Package Document"),
                .product(name: "CSS Standard", package: "css-standard"),
            ]
        ),

        .target(
            name: "W3C EPUB Open Container Format",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Package Document"),
                .product(name: "RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),

        .target(
            name: "W3C EPUB",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Publications"),
                .target(name: "W3C EPUB Content Documents"),
                .target(name: "W3C EPUB Package Document"),
                .target(name: "W3C EPUB Navigation Document"),
                .target(name: "W3C EPUB Fixed Layouts"),
                .target(name: "W3C EPUB Open Container Format"),
            ]
        ),

        .testTarget(
            name: "W3C EPUB Tests",
            dependencies: [
                .target(name: "W3C EPUB Shared"),
                .target(name: "W3C EPUB Package Document"),
                .target(name: "W3C EPUB Navigation Document"),
                .target(name: "W3C EPUB Fixed Layouts"),
                .target(name: "W3C EPUB Open Container Format"),
                .product(name: "BCP 47", package: "ietf-bcp-47"),
                .product(name: "RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
