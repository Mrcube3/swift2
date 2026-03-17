// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "anoter",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "anoter", targets: ["anoter"])
    ],
    targets: [
        .executableTarget(
            name: "anoter",
            path: "Sources"
        )
    ]
)
