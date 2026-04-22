// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NomaFetch",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "NomaFetch", type: .dynamic, targets: ["NomaFetch"])
    ],
    targets: [
        .target(
            name: "NomaFetch",
            path: "Sources/NomaFetch"
        ),
        .testTarget(
            name: "NomaFetchTests",
            dependencies: ["NomaFetch"],
            path: "Tests/NomaFetchTests"
        ),
    ]
)
