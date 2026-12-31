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

        .library(name: "W3C EPUB", targets: ["W3C EPUB"]),
        .library(name: "W3C EPUB Publications", targets: ["W3C EPUB Publications"]),
        .library(name: "W3C EPUB Content Documents", targets: ["W3C EPUB Content Documents"]),
        .library(name: "W3C EPUB Package Document", targets: ["W3C EPUB Package Document"]),
        .library(name: "W3C EPUB Navigation Document", targets: ["W3C EPUB Navigation Document"]),
        .library(name: "W3C EPUB Fixed Layouts", targets: ["W3C EPUB Fixed Layouts"]),
        .library(
            name: "W3C EPUB Open Container Format",
            targets: ["W3C EPUB Open Container Format"]
        ),

    ],
    traits: [
        .trait(
            name: "IETFBCP47",
            description: "W3C EPUB Content Documents, which takes the language tags of ietf-bcp-47."
        ),
        .trait(
            name: "PackageDocument",
            description: "W3C EPUB Package Document, which takes ietf-bcp-47, ietf-rfc-3987 and iso-8601-1."
        ),
        .trait(
            name: "IETFRFC3987",
            description: "W3C EPUB Navigation Document, which takes the IRI references of ietf-rfc-3987."
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/iso-21320-1", branch: "main"),

    ],
    targets: [

        .target(
            name: "W3C EPUB",
            dependencies: [
                .product(name: "W3C", package: "w3c-publications"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),

        .target(
            name: "W3C EPUB Publications",
            dependencies: [
                .target(name: "W3C EPUB")
            ]
        ),

        .target(
            name: "W3C EPUB Content Documents",
            dependencies: [
                .target(name: "W3C EPUB"),
                .target(name: "W3C EPUB Publications"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["IETFBCP47"])),
                .product(name: "ISO 21320-1", package: "iso-21320-1", condition: .when(traits: ["IETFBCP47"])),
            ]
        ),

        .target(
            name: "W3C EPUB Package Document",
            dependencies: [
                .target(name: "W3C EPUB"),
                .target(name: "W3C EPUB Publications"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["PackageDocument"])),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987", condition: .when(traits: ["PackageDocument"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["PackageDocument"])),
                .product(name: "ISO 8601-1", package: "iso-8601-1", condition: .when(traits: ["PackageDocument"])),
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["PackageDocument"])),
            ]
        ),

        .target(
            name: "W3C EPUB Navigation Document",
            dependencies: [
                .target(name: "W3C EPUB"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987", condition: .when(traits: ["IETFRFC3987"])),
            ]
        ),

        .target(
            name: "W3C EPUB Fixed Layouts",
            dependencies: [
                .target(name: "W3C EPUB"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
            ]
        ),

        .target(
            name: "W3C EPUB Open Container Format",
            dependencies: [
                .target(name: "W3C EPUB"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "ISO 21320-1", package: "iso-21320-1"),
            ]
        ),

        .testTarget(
            name: "W3C EPUB Tests",
            dependencies: [
                .target(name: "W3C EPUB"),
                .target(name: "W3C EPUB Publications"),
                .target(name: "W3C EPUB Content Documents"),
                .target(name: "W3C EPUB Package Document"),
                .target(name: "W3C EPUB Navigation Document"),
                .target(name: "W3C EPUB Fixed Layouts"),
                .target(name: "W3C EPUB Open Container Format"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["PackageDocument"])),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "ISO 21320-1", package: "iso-21320-1"),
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
