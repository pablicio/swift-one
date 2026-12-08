// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Serra",
    targets: [
        .target(name: "SerraCore"),
        .executableTarget(
            name: "serra",
            dependencies: ["SerraCore"]
        ),
    ],
    swiftLanguageModes: [.v5]
)
