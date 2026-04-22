// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NomaTime",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "NomaTime", type: .dynamic, targets: ["NomaTime"])
    ],
    targets: [
        .target(
            name: "NomaTime",
            path: "Sources/NomaTime"
        ),
        .testTarget(
            name: "NomaTimeTests",
            dependencies: ["NomaTime"],
            path: "Tests/NomaTimeTests"
        ),
    ]
)
