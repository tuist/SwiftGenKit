// swift-tools-version:5.9
import PackageDescription

let package = Package(
  name: "SwiftGenKit",
  platforms: [
    .macOS(.v10_15),
  ],
  products: [
    .library(name: "SwiftGenKit", targets: ["SwiftGenKit"]),
  ],
  dependencies: [
    .package(url: "https://github.com/jpsim/Yams.git", from: "5.0.1"),
    .package(url: "https://github.com/kylef/PathKit.git", from: "1.0.1"),
    .package(url: "https://github.com/stencilproject/Stencil.git", from: "0.15.1"),
    .package(url: "https://github.com/tid-kijyun/Kanna.git", from: "5.2.7"),
    .package(url: "https://github.com/krzysztofzablocki/Difference.git", from: "1.0.2"),
  ],
  targets: [
    .target(name: "SwiftGenKit", dependencies: [
      // Interface Builder and Core Data parsing (the only Kanna users) is macOS-only: their
      // accessors need UIKit, AppKit or CoreData, and libxml2 complicates static Linux builds.
      .product(name: "Kanna", package: "Kanna", condition: .when(platforms: [.macOS])),
      "PathKit",
      "Stencil",
      "Yams",
    ]),
    .testTarget(name: "SwiftGenKitTests", dependencies: [
      "SwiftGenKit",
      "TestUtils",
    ]),
    .target(name: "TestUtils", dependencies: [
      "Difference",
      "PathKit",
      "Stencil",
      "SwiftGenKit",
    ], resources: [
      .copy("Fixtures/Resources"),
      .copy("Fixtures/StencilContexts"),
    ]),
  ],
  swiftLanguageVersions: [.v5]
)
