import Domain
import SwiftUI

public struct BossPill: View {
    public let boss: Boss
    public let hasAlarm: Bool
    public let characterLabel: String?

    public init(boss: Boss, hasAlarm: Bool = false, characterLabel: String? = nil) {
        self.boss = boss
        self.hasAlarm = hasAlarm
        self.characterLabel = characterLabel
    }

    public var body: some View {
        HStack(spacing: 6) {
            Image(systemName: BossStyle.symbolName(for: boss))
                .font(.caption.weight(.semibold))
                .foregroundStyle(BossStyle.color(for: boss))
            VStack(alignment: .leading, spacing: 1) {
                HStack(spacing: 4) {
                    Text(verbatim: boss.name)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                    if hasAlarm {
                        Image(systemName: "bell.fill")
                            .font(.caption2)
                            .foregroundStyle(.orange)
                    }
                }
                Text(verbatim: subtitleText)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(BossStyle.color(for: boss).opacity(0.10), in: RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(BossStyle.color(for: boss).opacity(0.25), lineWidth: 1)
        )
    }

    private var subtitleText: String {
        if let characterLabel {
            return "\(boss.location.name) · \(characterLabel)"
        }
        return boss.location.name
    }
}
