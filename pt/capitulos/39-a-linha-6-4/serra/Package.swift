// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Serra",
    products: [
        .library(name: "SerraCore", targets: ["SerraCore"])
    ],
    targets: [
        .target(name: "SerraCore"),
        .executableTarget(
            name: "serra",
            dependencies: ["SerraCore"]
        ),
        .executableTarget(
            name: "provas",
            dependencies: ["SerraCore"]
        ),
        .testTarget(
            name: "SerraCoreTests",
            dependencies: ["SerraCore"]
        ),
    ],
    swiftLanguageModes: [.v5]
)
