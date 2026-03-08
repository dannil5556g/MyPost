import ProjectDescription

public enum MyPostSettings {
    public static func settings() -> Settings {
        Settings.settings(
            base: [
                "SWIFT_VERSION": "5.0",
                "IPHONEOS_DEPLOYMENT_TARGET": "16.0",
                "DEVELOPMENT_TEAM": "",
                "CODE_SIGN_STYLE": "Automatic"
            ],
            configurations: [
                .debug(name: "Debug"),
                .release(name: "Release")
            ]
        )
    }
}
