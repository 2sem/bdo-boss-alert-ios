import Foundation

public enum BossCategory: String, Codable, Sendable {
    case classic
    case ocean
    case hunting
    case morningLight
}

public enum Boss: String, CaseIterable, Codable, Sendable, Identifiable {
    case kzarka
    case nouver
    case karanda
    case kutum
    case quint
    case muraka
    case offin
    case garmoth
    case vell
    case rawrRawr
    case sangoon
    case goldenPigKing
    case uturi
    case bulgasal

    public var id: String { rawValue }

    public var name: String {
        switch self {
        case .kzarka: return "크자카"
        case .nouver: return "누베르"
        case .karanda: return "카란다"
        case .kutum: return "쿠툼"
        case .quint: return "귄트"
        case .muraka: return "무라카"
        case .offin: return "오핀"
        case .garmoth: return "가모스"
        case .vell: return "벨"
        case .rawrRawr: return "라우라우"
        case .sangoon: return "산군"
        case .goldenPigKing: return "금돼지왕"
        case .uturi: return "우투리"
        case .bulgasal: return "불가살"
        }
    }

    public var fullName: String {
        switch self {
        case .offin: return "미루목 파괴자 오핀"
        default: return name
        }
    }

    public var englishName: String {
        switch self {
        case .kzarka: return "Kzarka"
        case .nouver: return "Nouver"
        case .karanda: return "Karanda"
        case .kutum: return "Kutum"
        case .quint: return "Quint"
        case .muraka: return "Muraka"
        case .offin: return "Offin"
        case .garmoth: return "Garmoth"
        case .vell: return "Vell"
        case .rawrRawr: return "Rawr-Rawr"
        case .sangoon: return "Sangoon"
        case .goldenPigKing: return "Golden Pig King"
        case .uturi: return "Uturi"
        case .bulgasal: return "Bulgasal"
        }
    }

    public var location: BossLocation {
        switch self {
        case .kzarka: return .serendiaShrine
        case .nouver: return .valenciaDesert
        case .karanda: return .karandaRidge
        case .kutum: return .scarletSandChamber
        case .quint: return .quintHill
        case .muraka: return .manshaForest
        case .offin: return .mirumokRuins
        case .garmoth: return .garmothNest
        case .vell: return .vellsRealm
        case .rawrRawr: return .naxion
        case .sangoon: return .hogung
        case .goldenPigKing: return .goldenPigCave
        case .uturi: return .musinje
        case .bulgasal: return .holbon
        }
    }

    public var category: BossCategory {
        switch self {
        case .vell: return .ocean
        case .rawrRawr: return .hunting
        case .sangoon, .goldenPigKing, .uturi, .bulgasal: return .morningLight
        default: return .classic
        }
    }

    public var despawnMinutes: Int {
        switch self {
        case .quint, .muraka: return 15
        default: return 30
        }
    }

    public var hasBlackPhoenixChance: Bool {
        category == .morningLight
    }

    public var tipNote: String? {
        switch self {
        case .garmoth: return "주간 보상 최대 3회 (목요일 00:00 초기화)"
        case .vell: return "출현 30분 전 인게임 알림 · 대양 이동 시간 여유 필요"
        case .rawrRawr: return "주간 의뢰로 주요 보상 수령 · 출현 5분 후 낙시온 기운 활성화"
        case .quint, .muraka: return "15분 내 미처치 시 자연 소멸"
        case .sangoon, .goldenPigKing, .uturi, .bulgasal: return "출현 시 확률적으로 흑봉황이 대신 등장"
        default: return nil
        }
    }

    public var defaultFirstAlarmMinutes: Int {
        switch self {
        case .vell: return 30
        default: return 15
        }
    }

    public var defaultSecondAlarmMinutes: Int {
        switch self {
        case .vell: return 10
        default: return 5
        }
    }
}
