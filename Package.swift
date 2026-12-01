// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorSim",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorSim",
            targets: ["SimPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "SimPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/SimPlugin"),
        .testTarget(
            name: "SimPluginTests",
            dependencies: ["SimPlugin"],
            path: "ios/Tests/SimPluginTests")
    ]
)
