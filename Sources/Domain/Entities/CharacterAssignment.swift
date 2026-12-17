import Foundation

public struct CharacterAssignment: Codable, Equatable, Sendable, Identifiable {
    public let location: BossLocation
    public var characterName: String?
    public var characterClass: String?
    public var memo: String?

    public var id: BossLocation { location }

    public init(
        location: BossLocation,
        characterName: String? = nil,
        characterClass: String? = nil,
        memo: String? = nil
    ) {
        self.location = location
        self.characterName = Self.normalized(characterName)
        self.characterClass = Self.normalized(characterClass)
        self.memo = Self.normalized(memo)
    }

    public var displayLabel: String {
        switch (characterName, characterClass) {
        case let (name?, cls?):
            return "\(name) (\(cls))"
        case let (name?, nil):
            return name
        case let (nil, cls?):
            return "\(cls) 부캐"
        case (nil, nil):
            return "배치된 캐릭터"
        }
    }

    private static func normalized(_ value: String?) -> String? {
        guard let trimmed = value?.trimmingCharacters(in: .whitespacesAndNewlines),
              !trimmed.isEmpty else {
            return nil
        }
        return trimmed
    }

    public static let suggestedClasses: [String] = [
        "위치", "위자드", "샤이", "레인저", "가디언",
        "다크나이트", "아처", "소서러", "우사", "매구",
        "도사", "스칼라", "드라카니아", "커세어", "워리어"
    ]
}
