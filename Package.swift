// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "renovate-swift",
    products: [
        .library(
            name: "renovate-swift",
            targets: ["renovate-swift"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onevcat/Kingfisher", from: "8.0.0"),
        .package(url: "https://github.com/Alamofire/Alamofire", from: "4.0.0")
    ],
    targets: [
        .target(
            name: "renovate-swift",
            dependencies: ["Kingfisher", "Alamofire"]
        ),
        .testTarget(
            name: "renovate-swiftTests",
            dependencies: ["renovate-swift"]
        ),
    ]
)
