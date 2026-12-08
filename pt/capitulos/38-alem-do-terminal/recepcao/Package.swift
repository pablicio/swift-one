// swift-tools-version: 6.0
import PackageDescription

// Ponto conferido do SwiftCrossUI, 16 de novembro de 2026.
let crossUI = "f673fcd5201ae8f94bd0a6bf8c3aaa6882084740"

let package = Package(
    name: "Recepcao",
    dependencies: [
        .package(
            url: "https://github.com/moreSwift/swift-cross-ui",
            revision: crossUI
        ),
        .package(path: "../serra"),
    ],
    targets: [
        .executableTarget(
            name: "Recepcao",
            dependencies: [
                .product(
                    name: "SwiftCrossUI",
                    package: "swift-cross-ui"
                ),
                .product(
                    name: "DefaultBackend",
                    package: "swift-cross-ui"
                ),
                .product(name: "SerraCore", package: "serra"),
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
