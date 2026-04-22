// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NomaSearch",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "NomaSearch", type: .dynamic, targets: ["NomaSearch"])
    ],
    targets: [
        .target(
            name: "NomaSearch",
            path: "Sources/NomaSearch"
        ),
        .testTarget(
            name: "NomaSearchTests",
            dependencies: ["NomaSearch"],
            path: "Tests/NomaSearchTests"
        ),
    ]
)
