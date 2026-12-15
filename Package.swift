// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Apple", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.2/CBox3D_Apple.artifactbundle.zip", checksum: "667ebd2a5ab687fd13065078ab8fad9ca93276d674c3b8478b74e0c2be588316"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Linux", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.2/CBox3D_Linux.artifactbundle.zip", checksum: "6c7b51ca51b398df590bb730a58dcfa61c4915c6a467692993d0b9d12951cf65"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Windows", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.2/CBox3D_Windows.artifactbundle.zip", checksum: "05e46f98459e16a38049cbe8f808eb1ea8891a1b793f019e4a6756a9bfa62390"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

// BEGIN PLATFORMS (written by the shared-actions manifest writer from its platforms.json; empty on main)
let platforms: [SupportedPlatform] = [.macOS("15.0"), .iOS("18.0"), .tvOS("26.0"), .visionOS("26.0")]
// END PLATFORMS

let package = Package(
    name: "swift-box3d",
    platforms: platforms.isEmpty ? nil : platforms, // SwiftPM rejects an empty list
    products: [.library(name: "Box3D", targets: ["Box3D"])],
    targets: binaries + [
        .target(name: "Box3D", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "Box3DTests", dependencies: ["Box3D"])
    ]
)
