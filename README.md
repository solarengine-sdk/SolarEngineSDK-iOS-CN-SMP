# SolarEngineSDK-CN for iOS & macOS

Official SolarEngineSDK for iOS and macOS (CN Version - 国内版本).

## Requirements

- iOS 11.0+
- macOS 11.5+
- Xcode 12.0+
- Swift 5.3+

## Installation

### Swift Package Manager

#### Via Xcode

1. In Xcode, go to **File** > **Add Packages...**
2. Enter the repository URL:

   ```
   https://github.com/solarengine-sdk/SolarEngineSDK-iOS-CN-SMP
   ```

3. Select the version (e.g., `1.3.3` or later)
4. Click **Add Package**

**Important**: Add `-ObjC` to **Build Settings** > **Other Linker Flags** in your project. This is required for Objective-C categories.

#### Via Package.swift

Add the following to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/solarengine-sdk/SolarEngineSDK-iOS-CN-SMP", from: "1.3.3")
]
```

Then add it to your target:

```swift
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "SolarEngineSDK-CN", package: "SolarEngineSDK-iOS-CN-SMP")
        ]
    )
]
```

### Configuration (Required)

Add `-ObjC` to **Other Linker Flags** in your project:

1. Select your **target** in Xcode (not the project)
2. **Build Settings** > search "Other Linker Flags"
3. Double-click the value > click **+** > enter `-ObjC`

## Binary Release Maintenance

Version `1.3.3` uses the same XCFramework as CocoaPods `SolarEngineSDK` (`Pod_SolarEngineSDK-CN`). The SDK module is `SolarEngineSDK`.

The Git repository tracks the manifest and wrapper source. `SolarEngineSDK/` and `*.xcframework.zip` are intentionally ignored; distribute the binary as a GitHub Release asset.

For version `1.3.3`, use Git tag `1.3.3` and upload `SolarEngineSDK-CN-1.3.3.xcframework.zip` with `SolarEngineSDK.xcframework` at the archive root. The asset URL and its `swift package compute-checksum` must match `Package.swift`. For future versions, update the binary, archive, URL, checksum, documentation, and tag together.
