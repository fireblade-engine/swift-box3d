// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Apple", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.1/CBox3D_Apple.artifactbundle.zip", checksum: "532bfae3692f0fbd88404b434387eca33fabccb05c348e3c2a18fd066f412a43"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Linux", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.1/CBox3D_Linux.artifactbundle.zip", checksum: "f026f9e9ac50f70a13e1c90b4e6552be733e836b48d67e1cd3ba9cc41099fe31"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Windows", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.1/CBox3D_Windows.artifactbundle.zip", checksum: "e7dec82d07b809bd78abf1669ef83c2058e705d35c63b08a2f9208239bd0f7de"),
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
    platforms: platforms,
    products: [.library(name: "Box3D", targets: ["Box3D"])],
    targets: binaries + [
        .target(name: "Box3D", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "Box3DTests", dependencies: ["Box3D"])
    ]
)
