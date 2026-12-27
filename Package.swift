// swift-tools-version:5.9
// Swift Package for the HiTechCloud Network SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudNetwork",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudNetwork", targets: ["HiTechCloudNetwork"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudNetwork",
            path: "swift/Sources/HiTechCloudNetwork"
        ),
        .testTarget(
            name: "HiTechCloudNetworkTests",
            dependencies: ["HiTechCloudNetwork"],
            path: "swift/Tests/HiTechCloudNetworkTests"
        ),
        .executableTarget(
            name: "HiTechCloudNetworkExample",
            dependencies: ["HiTechCloudNetwork"],
            path: "swift/Examples/Basic"
        ),
    ]
)
