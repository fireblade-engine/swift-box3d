// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
#if os(macOS)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Apple", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.0/CBox3D_Apple.artifactbundle.zip", checksum: "3277e37cff8d535bd5a72f3bbdc7f341ea20068036b93fd98f339c9f3a19881f"),
]
#elseif os(Linux)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Linux", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.0/CBox3D_Linux.artifactbundle.zip", checksum: "e4620118e56ef2be6720a45592549101ff0c8f5d506056da2336c3667b6540e0"),
]
#elseif os(Windows)
let binaries: [Target] = [
    .binaryTarget(name: "CBox3D_Windows", url: "https://github.com/fireblade-engine/swift-box3d/releases/download/0.1.0/CBox3D_Windows.artifactbundle.zip", checksum: "a9a4bf4ce1049736f9ee0a82a19c32868bbf4dd1bbe235c49f4a3ba66942a02e"),
]
#else
let binaries: [Target] = []
#endif
// END BINARIES

let package = Package(
    name: "swift-box3d",
    platforms: [.macOS(.v15), .iOS(.v18), .tvOS(.v26), .visionOS(.v26)],
    products: [.library(name: "Box3D", targets: ["Box3D"])],
    targets: binaries + [
        .target(name: "Box3D", dependencies: binaries.map { .target(name: $0.name) }),
        .testTarget(name: "Box3DTests", dependencies: ["Box3D"])
    ]
)
