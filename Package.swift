// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "KidozApplovinAdapter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "KidozApplovinAdapter",
            targets: ["KidozApplovinAdapterTarget"]
        )
    ],
    dependencies: [
            .package(url: "https://github.com/Kidoz-SDK/kidoz-sdk-swift-package.git", from: "11.0.0"),
            .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", "11.4.4"..<"14.0.0")
        ],
    targets: [
        
        .target(
            name: "KidozApplovinAdapterTarget",
            dependencies: [
                .product(name: "KidozSDK", package: "kidoz-sdk-swift-package"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
                "KidozApplovinAdapter"
            ]
        ),
        .binaryTarget(
            name: "KidozApplovinAdapter",
            url: "https://github.com/Kidoz-SDK/kidoz-ios-frameworks/raw/refs/heads/main/mediation/applovin/3.0.0/KidozApplovinAdapter.zip",
            checksum: "4de7bac286fcd93f95344d09543d62fffe755631e6e9cdc8645a722e6e89ea8f"
        )
    ]
)
