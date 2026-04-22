// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NomaBrowser",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "NomaBrowser", type: .dynamic, targets: ["NomaBrowser"])
    ],
    targets: [
        .target(
            name: "NomaBrowser",
            path: "Sources/NomaBrowser",
            linkerSettings: [
                .linkedFramework("WebKit"),
                .linkedFramework("AppKit"),
            ]
        ),
        .testTarget(
            name: "NomaBrowserTests",
            dependencies: ["NomaBrowser"],
            path: "Tests/NomaBrowserTests",
            resources: [.copy("Fixtures")]
        ),
    ]
)
