// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Apple", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.3/CBox3D_Apple.artifactbundle.zip", checksum: "865aa147a057c4ede01f92fd0720e18d1bb0106d0da48d1892df430b72123d41"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Linux", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.3/CBox3D_Linux.artifactbundle.zip", checksum: "ab4554558026ade057d30001bd76ed22b7746f738aae1bff078ccc88e349955e"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Windows", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.3/CBox3D_Windows.artifactbundle.zip", checksum: "41b253d91cce43da5388517dd9dd1a03e443cbc00d2112b5e08048cea9cc309b"),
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
