import Domain
import SwiftUI

private final class PresentationBundleToken {}

public extension Bundle {
    static var presentation: Bundle {
        Bundle(for: PresentationBundleToken.self)
    }
}

public extension BossStyle {
    static func assetName(for boss: Boss) -> String {
        "boss_\(boss.rawValue)"
    }
}

public struct BossAvatar: View {
    public let boss: Boss
    public let size: CGFloat
    public let cornerRadius: CGFloat

    public init(boss: Boss, size: CGFloat = 40, cornerRadius: CGFloat = 10) {
        self.boss = boss
        self.size = size
        self.cornerRadius = cornerRadius
    }

    public var body: some View {
        Image(BossStyle.assetName(for: boss), bundle: .presentation)
            .resizable()
            .scaledToFill()
            .frame(width: size, height: size)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(BossStyle.color(for: boss).opacity(0.45), lineWidth: 1)
            )
    }
}

public struct BossBanner: View {
    public let boss: Boss

    public init(boss: Boss) {
        self.boss = boss
    }

    public var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(BossStyle.assetName(for: boss), bundle: .presentation)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .clipped()

            LinearGradient(
                colors: [.clear, .black.opacity(0.25), .black.opacity(0.82)],
                startPoint: .top,
                endPoint: .bottom
            )

            VStack(alignment: .leading, spacing: 3) {
                Text(verbatim: "\(boss.fullName) (\(boss.englishName))")
                    .font(.title3.bold())
                    .foregroundStyle(.white)
                Text(verbatim: "\(boss.location.territory) · \(boss.location.name)")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.88))
            }
            .padding(14)
        }
        .frame(height: 180)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
