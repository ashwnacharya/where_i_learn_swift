// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ParkingLot",
    platforms: [
        .macOS(.v10_15)
    ],
    products: [
        .executable(name: "parkinglot-cli", targets: ["CLI"])
    ],
    targets: [
        .target(
            name: "DomainModel",
            dependencies: []
        ),
        .testTarget(
            name: "DomainModelTests",
            dependencies: ["DomainModel"]
        ),
        .executableTarget(
            name: "CLI",
            dependencies: ["DomainModel"]
        ),
    ]
)
