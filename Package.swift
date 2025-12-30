// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WeLink",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "WeLink",
            targets: ["WeLink"]),
    ],
    dependencies: [
        .package(url: "https://github.com/supabase/supabase-swift", from: "2.0.0")
    ],
    targets: [
        .target(
            name: "WeLink",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift")
            ]
        ),
        .testTarget(
            name: "WeLinkTests",
            dependencies: ["WeLink"]
        ),
    ]
)