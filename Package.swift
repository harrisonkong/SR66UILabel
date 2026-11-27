// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SR66UILabel",
    
    platforms: [
        .iOS(.v13)
    ],
    
    products: [
        .library(
            name: "SR66UILabel",
            targets: ["SR66UILabel"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis",
            from: "1.0.0"
        ),
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewUtilities",
            from: "1.0.0"
        )
    ],
    targets: [
        .target(
            name: "SR66UILabel",
            dependencies: [
                .product(
                    name: "SR66UIViewLengthCalculationBasis",
                    package: "SR66UIViewLengthCalculationBasis"
                ),
                .product(
                    name: "SR66UIViewUtilities",
                    package: "SR66UIViewUtilities"
                )
            ]
        )
    ]
)
