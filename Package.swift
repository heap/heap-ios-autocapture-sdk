// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "HeapIOSAutocapture",
    platforms: [
        .iOS(.v13),
        .macCatalyst(.v13),
        .macOS(.v11),
        .tvOS(.v13),
        .watchOS(.v6),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "HeapIOSAutocapture", targets: [
            "__HeapIOSAutocapture",
        ]),
    ],
    dependencies: [
        .package(url: "https://github.com/heap/heap-swift-core-sdk.git", from: "0.10.0"),
        .package(url: "https://github.com/ContentSquare/ios-ui-core-sdk.git", .upToNextMinor(from: "0.3.1")),
    ],
    targets: [
        .target(
            name: "__HeapIOSAutocapture",
            dependencies: [
                .product(name: "HeapSwiftCore", package: "heap-swift-core-sdk"),
                .product(name: "ContentsquareUICore", package: "ios-ui-core-sdk", condition: .when(platforms: [ .iOS, .macCatalyst ])),
                "HeapIOSAutocapture",
            ]
        ),
        .binaryTarget(
            name: "HeapIOSAutocapture",
            url: "https://github.com/heap/heap-ios-autocapture-sdk/releases/download/0.12.0-rc.1/package.zip",
            checksum: "d0d2da4488f65cb2cf64c854f2e8f1ec48546ce363f7dd06d827745fb44d73e4"
    )
    ],
    swiftLanguageVersions: [.v5]
)
