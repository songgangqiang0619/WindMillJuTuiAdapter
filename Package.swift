// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillJuTuiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "JuTuiAdapter", targets: ["JuTuiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://git.jutuiad.cn/jutuiad/jtadsdk_spm.git", exact: "4.6.1")
    ],
    targets: [
        .binaryTarget(name: "WindMillJuTuiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/b80bfd3decd393bdf78d740522f1450f392c9edb8d5a0f543382b4a93c42f3e9/WindMillJuTuiAdapter.xcframework.zip", checksum: "b80bfd3decd393bdf78d740522f1450f392c9edb8d5a0f543382b4a93c42f3e9"),
        .target(name: "JuTuiAdapterSupport", dependencies: [
            .target(name: "WindMillJuTuiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "JTAdSDK", package: "jtadsdk_spm")
        ])
    ]
)
