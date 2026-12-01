// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "EasyControlEdit",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "EasyControlCore",
            targets: ["EasyControlCore"]
        ),
        .executable(
            name: "EasyControlEdit",
            targets: ["EasyControlEditApp"]
        )
    ],
    targets: [
        .target(
            name: "EasyControlCore",
            linkerSettings: [
                .linkedFramework("CoreMIDI"),
                .linkedFramework("IOKit"),
                .linkedFramework("Foundation")
            ]
        ),
        .executableTarget(
            name: "EasyControlEditApp",
            dependencies: ["EasyControlCore"],
            linkerSettings: [
                .linkedFramework("AppKit"),
                .linkedFramework("SwiftUI"),
                .linkedFramework("CoreMIDI"),
                .linkedFramework("IOKit")
            ]
        ),
        .testTarget(
            name: "EasyControlTests",
            dependencies: ["EasyControlCore"]
        )
    ]
)
