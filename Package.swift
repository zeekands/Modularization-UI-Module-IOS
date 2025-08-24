// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "SharedUI",
  platforms: [.iOS(.v17)], // Perlu iOS 17+ karena SwiftUI
  products: [
    .library(
      name: "SharedUI",
      targets: ["SharedUI"]),
  ],
  dependencies: [
    // SharedUI tidak bergantung pada package lokal lain secara default
    // kecuali untuk SharedDomain jika ada Entities yang digunakannya.
    // Untuk komponen UI murni, mungkin tidak perlu SharedDomain di sini.
    // Namun jika ingin mengakses AppTab atau Entitas untuk helper View, tambahkan:
    // .package(path: "../SharedDomain"),
  ],
  targets: [
    .target(
      name: "SharedUI",
      dependencies: [
        // .product(name: "SharedDomain", package: "SharedDomain"), // Tambahkan jika perlu
      ]),
    .testTarget(
      name: "SharedUITests",
      dependencies: ["SharedUI"]),
  ]
)
