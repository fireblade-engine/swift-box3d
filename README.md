# swift-box3d

[![license](https://img.shields.io/badge/license-MIT-brightgreen.svg)](LICENSE)
[![release](https://img.shields.io/github/v/release/fireblade-engine/swift-box3d)](https://github.com/fireblade-engine/swift-box3d/releases/latest)
[![build](https://github.com/fireblade-engine/swift-box3d/actions/workflows/dependency.yml/badge.svg?branch=main)](https://github.com/fireblade-engine/swift-box3d/actions/workflows/dependency.yml)

[Box3D](https://github.com/erincatto/box3d), a 3D physics engine in C, as a Swift package with prebuilt static libraries. Developed and maintained as part of the [Fireblade Game Engine project](https://github.com/fireblade-engine).

---

## Installation

swift-box3d requires Swift 6.2 or later and Swift Package Manager (SPM). It supports macOS, iOS, tvOS, and visionOS (arm64), Linux (x86_64), and Windows (x86_64).

Add it to your `Package.swift`:

```swift
// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MyGame",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(url: "https://github.com/fireblade-engine/swift-box3d.git", .upToNextMinor(from: "0.1.0"))
    ],
    targets: [
        .executableTarget(
            name: "MyGame",
            dependencies: [.product(name: "Box3D", package: "swift-box3d")])
    ]
)
```

Box3D is still at version 0.x, so minor versions may break: the range above stays within one minor version.

> [!IMPORTANT]
> Depend on a release, not on `main`: the prebuilt libraries are attached to releases only.

---

## Quickstart

The `Box3D` module exposes the C API of Box3D unchanged:

```swift
import Box3D

func heightAfterOneSecond() -> Float {
    var worldDef = b3DefaultWorldDef()
    worldDef.gravity = b3Vec3(x: 0, y: -9.81, z: 0)
    let world = b3CreateWorld(&worldDef)
    defer { b3DestroyWorld(world) }

    var bodyDef = b3DefaultBodyDef()
    bodyDef.type = b3_dynamicBody
    bodyDef.position = b3Vec3(x: 0, y: 10, z: 0)
    let body = b3CreateBody(world, &bodyDef)

    var cube = b3MakeCubeHull(1)
    var shapeDef = b3DefaultShapeDef()
    _ = b3CreateHullShape(body, &shapeDef, &cube.base)

    for _ in 0..<60 { b3World_Step(world, 1.0 / 60.0, 4) }
    return b3Body_GetPosition(body).y
}
```

The full API is documented in the [Box3D repository](https://github.com/erincatto/box3d).

---

## Versioning

Versions follow upstream: MAJOR.MINOR is the Box3D version, and PATCH is the upstream patch × 100 plus the revision of this package. Each release names the exact upstream tag.

---

## Contributing

This project is maintained by [Christian Treffs](https://github.com/ctreffs). Report problems with the library itself [upstream](https://github.com/erincatto/box3d/issues), and problems with this package [here](https://github.com/fireblade-engine/swift-box3d/issues).

How to build, test, update, and release it: [dependency repo guide](https://github.com/fireblade-engine/shared-actions/blob/main/docs/dependency-repos.md).

---

## License

The code in this repository is licensed under the MIT License. See [LICENSE](LICENSE) for details.

The packaged library keeps its own license, which your product must also follow: Box3D, MIT License, [LICENSES/Box3D.txt](LICENSES/Box3D.txt).
