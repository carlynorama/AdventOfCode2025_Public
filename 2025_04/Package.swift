// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "2025_04",
    platforms: [.macOS(.v26)],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "2025_04"
        ),
        .testTarget(
            name: "2025_04Tests",
            dependencies: ["2025_04"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
