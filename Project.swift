import ProjectDescription

let bundlePrefix = "com.2sem.bossbell"
let deploymentTargets: DeploymentTargets = .iOS("17.0")

let baseSettings: SettingsDictionary = [
    "SWIFT_VERSION": "5.0",
    "MARKETING_VERSION": "1.0.0",
    "CURRENT_PROJECT_VERSION": "1",
]

func framework(
    _ name: String,
    dependencies: [TargetDependency] = [],
    resources: ResourceFileElements? = nil
) -> Target {
    .target(
        name: name,
        destinations: .iOS,
        product: .framework,
        bundleId: "\(bundlePrefix).\(name.lowercased())",
        deploymentTargets: deploymentTargets,
        sources: ["Sources/\(name)/**"],
        resources: resources,
        dependencies: dependencies,
        settings: .settings(base: baseSettings)
    )
}

func unitTests(_ name: String, testing target: String) -> Target {
    .target(
        name: name,
        destinations: .iOS,
        product: .unitTests,
        bundleId: "\(bundlePrefix).\(name.lowercased())",
        deploymentTargets: deploymentTargets,
        sources: ["Tests/\(name)/**"],
        dependencies: [.target(name: target)],
        settings: .settings(base: baseSettings)
    )
}

let project = Project(
    name: "BossBell",
    options: .options(
        defaultKnownRegions: ["ko", "en"],
        developmentRegion: "ko"
    ),
    settings: .settings(
        base: baseSettings,
        configurations: [
            .debug(name: "Debug", xcconfig: "Configs/App.xcconfig"),
            .release(name: "Release", xcconfig: "Configs/App.xcconfig"),
        ]
    ),
    targets: [
        .target(
            name: "BossBell",
            destinations: [.iPhone],
            product: .app,
            bundleId: bundlePrefix,
            deploymentTargets: deploymentTargets,
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "우두머리 벨",
                "CFBundleShortVersionString": "$(MARKETING_VERSION)",
                "CFBundleVersion": "$(CURRENT_PROJECT_VERSION)",
                "CFBundleDevelopmentRegion": "ko",
                "UILaunchScreen": ["UIColorName": "LaunchBackground"],
                "UISupportedInterfaceOrientations": ["UIInterfaceOrientationPortrait"],
                "ITSAppUsesNonExemptEncryption": false,
            ]),
            sources: ["Sources/App/**"],
            resources: ["Resources/App/**"],
            dependencies: [
                .target(name: "Presentation"),
                .target(name: "Data"),
                .target(name: "Domain"),
            ],
            settings: .settings(base: baseSettings)
        ),
        framework("Domain"),
        framework("Data", dependencies: [.target(name: "Domain")]),
        framework("Presentation", dependencies: [.target(name: "Domain")], resources: ["Resources/Presentation/**"]),
        unitTests("DomainTests", testing: "Domain"),
        unitTests("DataTests", testing: "Data"),
    ],
    schemes: [
        .scheme(
            name: "BossBell",
            shared: true,
            buildAction: .buildAction(targets: ["BossBell"]),
            testAction: .targets(["DomainTests", "DataTests"]),
            runAction: .runAction(executable: "BossBell")
        ),
        .scheme(
            name: "UnitTests",
            shared: true,
            buildAction: .buildAction(targets: ["DomainTests", "DataTests"]),
            testAction: .targets(["DomainTests", "DataTests"])
        ),
    ]
)
