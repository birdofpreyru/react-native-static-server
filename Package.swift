// swift-tools-version: 6.0

import Foundation
import PackageDescription

let package = Package(
  name: "ReactNativeStaticServer",
  platforms: [.iOS("15.1"),.macCatalyst("12.0")],
  products: [
    .library(name: "ReactNativeStaticServer", targets: ["ReactNativeStaticServer"]),
  ],
  dependencies: [
    .package(name: "ReactNative", path: "../../../../xcframeworks"),
    .package(name: "React-GeneratedCode", path: "../../../ios"),
  ],
  targets: [
    .binaryTarget(
      name: "ReactNativeStaticServerPrebuilt",
      path: "ios/build/ReactNativeStaticServerPrebuilt.xcframework",
    ),
    .target(
      name: "ReactNativeStaticServer",
      dependencies: [
        .product(name: "ReactHeaders", package: "ReactNative"),
        .product(name: "ReactNativeHeaders", package: "ReactNative"),
        .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
        .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
        "ReactNativeStaticServerPrebuilt",
      ],
      path: ".",
      exclude: ["example", "node_modules"].filter {
        FileManager.default.fileExists(atPath: "\(Context.packageDirectory)/\($0)")
      },
      sources: ["ios"],
      publicHeadersPath: "ios",
      cSettings: [
        .define("RCT_NEW_ARCH_ENABLED", to: "1"),
        .headerSearchPath("ios"),
        .headerSearchPath("."),
        .unsafeFlags(["-include", "react-native-spm-prefix.h"]),
      ],
      cxxSettings: [
        .define("RCT_NEW_ARCH_ENABLED", to: "1"),
        .headerSearchPath("ios"),
        .headerSearchPath("."),
        .unsafeFlags(["-include", "react-native-spm-prefix.h"]),
        .define("DEBUG", .when(configuration: .debug)),
        .define("NDEBUG", .when(configuration: .release)),
      ],
      linkerSettings: [
        .linkedFramework("AVFoundation"),
        .linkedFramework("Photos"),
        .linkedFramework("UniformTypeIdentifiers"),
        .linkedFramework("UIKit"),
        .linkedFramework("Foundation"),
        .linkedFramework("CoreGraphics"),
      ],
    ),
  ],
  cxxLanguageStandard: .cxx20
)
