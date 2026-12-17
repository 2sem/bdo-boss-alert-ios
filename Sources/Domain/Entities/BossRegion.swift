import Foundation

public enum BossRegion: String, CaseIterable, Codable, Sendable, Identifiable {
    case kr
    case na
    case eu

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .kr: return "한국 (KR)"
        case .na: return "북미 (NA)"
        case .eu: return "유럽 (EU)"
        }
    }

    public var shortName: String {
        rawValue.uppercased()
    }

    public var timeZoneIdentifier: String {
        switch self {
        case .kr: return "Asia/Seoul"
        case .na: return "America/Los_Angeles"
        case .eu: return "Europe/Berlin"
        }
    }

    public var timeZone: TimeZone {
        TimeZone(identifier: timeZoneIdentifier) ?? TimeZone(secondsFromGMT: 0)!
    }

    public var timeZoneLabel: String {
        switch self {
        case .kr: return "KST (UTC+9)"
        case .na: return "PT (서머타임 자동 반영)"
        case .eu: return "CET/CEST (서머타임 자동 반영)"
        }
    }

    public var scheduleSummary: String {
        switch self {
        case .kr: return "한국 서버 기준 시간표 (라우라우 매일 19:30 포함)"
        case .na: return "북미 서버 기준 시간표 (PT 현지 시간 기준)"
        case .eu: return "유럽 서버 기준 시간표 (CET/CEST 현지 시간 기준)"
        }
    }
}
