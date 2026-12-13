// swift-tools-version: 6.2
import PackageDescription

// BEGIN BINARIES (written by the shared-actions manifest writer; empty on main, filled at release tags)
let binaries: [Target] = []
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
