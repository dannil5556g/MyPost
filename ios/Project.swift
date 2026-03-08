import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "MyPost",
    organizationName: "MyPost",
    settings: MyPostSettings.settings(),
    targets: [
        Target(
            name: "MyPost",
            destinations: .iOS,
            product: .app,
            bundleId: "com.mypost.app",
            deploymentTargets: .iOS("16.0"),
            infoPlist: .extendingDefault(with: [
                "UILaunchScreen": ["UIColorName": "", "UIImageName": ""],
                "CFBundleDisplayName": "MyPost",
                "UISupportedInterfaceOrientations": ["UIInterfaceOrientationPortrait"],
                "UIApplicationSceneManifest": [
                    "UIApplicationSupportsMultipleScenes": false
                ]
            ]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            entitlements: nil,
            dependencies: []
        )
    ]
)
