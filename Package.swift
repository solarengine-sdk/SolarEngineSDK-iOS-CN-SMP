// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SolarEngineSDK-CN",
    platforms: [
        .iOS(.v11),
        .macOS(.v11)
    ],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "SolarEngineSDK-CN",
            targets: ["SolarEngineSDKCNTarget"]
        ),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
    ],
    targets: [
        // Binary target for the xcframework
        .binaryTarget(
            name: "SolarEngineSDKCNBinary",
            url: "https://github.com/solarengine-sdk/SolarEngineSDK-iOS-CN-SMP/releases/download/1.3.1/SolarEngineSDK-CN-1.3.1.xcframework.zip",
            checksum: "5432f75f12b12cef0266f8745083257bef6d34fd8a728edcf94b16a8b426e2a9"
        ),
        
        // Wrapper target to add system frameworks and libraries
        .target(
            name: "SolarEngineSDKCNTarget",
            dependencies: ["SolarEngineSDKCNBinary"],
            linkerSettings: [
                // System frameworks
                .linkedFramework("Security"),
                .linkedFramework("CoreTelephony", .when(platforms: [.iOS])),
                .linkedFramework("AdSupport", .when(platforms: [.iOS])),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("AdServices", .when(platforms: [.iOS])),
                .linkedFramework("AppTrackingTransparency", .when(platforms: [.iOS])),
                .linkedLibrary("sqlite3")
            ]
        )
    ]
)
