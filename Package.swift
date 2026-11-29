// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "TelegramSender",
    platforms: [.iOS(.v12)],
    products: [
        .executable(name: "TelegramSender", targets: ["TelegramSender"])
    ],
    targets: [
        .executableTarget(
            name: "TelegramSender",
            path: "Sources/TelegramSender"
        )
    ]
)