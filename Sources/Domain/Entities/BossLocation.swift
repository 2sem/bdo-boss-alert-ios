import Foundation

public enum BossLocation: String, CaseIterable, Codable, Sendable, Identifiable {
    case serendiaShrine
    case valenciaDesert
    case karandaRidge
    case scarletSandChamber
    case quintHill
    case manshaForest
    case mirumokRuins
    case garmothNest
    case vellsRealm
    case naxion
    case hogung
    case goldenPigCave
    case musinje
    case holbon

    public var id: String { rawValue }

    public var name: String {
        switch self {
        case .serendiaShrine: return "세렌디아 신전"
        case .valenciaDesert: return "발렌시아 사막"
        case .karandaRidge: return "카란다 능선"
        case .scarletSandChamber: return "붉은 모래 석실"
        case .quintHill: return "귄트 언덕"
        case .manshaForest: return "만샤의 숲"
        case .mirumokRuins: return "미루목 유적지"
        case .garmothNest: return "가모스의 둥지"
        case .vellsRealm: return "벨의 영역"
        case .naxion: return "낙시온"
        case .hogung: return "호궁"
        case .goldenPigCave: return "금돼지굴"
        case .musinje: return "무신제"
        case .holbon: return "홀본"
        }
    }

    public var territory: String {
        switch self {
        case .serendiaShrine: return "세렌디아"
        case .valenciaDesert, .scarletSandChamber: return "발렌시아"
        case .karandaRidge, .quintHill, .manshaForest: return "칼페온"
        case .mirumokRuins: return "카마실비아"
        case .garmothNest: return "드리간"
        case .vellsRealm: return "대양"
        case .naxion: return "오딜리타"
        case .hogung, .goldenPigCave, .musinje, .holbon: return "아침의 나라"
        }
    }

    public var detailHint: String {
        switch self {
        case .serendiaShrine: return "세렌디아 신전 가장 안쪽 제단"
        case .valenciaDesert: return "모래알 바자르 남동쪽 사막 (정제수·팔각차 준비)"
        case .karandaRidge: return "델페 기사단 성 북쪽 카란다 능선 정상"
        case .scarletSandChamber: return "모래알 바자르 남서쪽 붉은 모래 석실 내부"
        case .quintHill: return "에페리아 항구 동쪽 귄트 언덕"
        case .manshaForest: return "트렌트 마을 북동쪽 만샤의 숲"
        case .mirumokRuins: return "카마실비아 미루목 유적지 북쪽"
        case .garmothNest: return "드벤크룬 북쪽 가모스의 둥지"
        case .vellsRealm: return "레마섬 북쪽 대양 (선박 이동 시간 고려)"
        case .naxion: return "오딜리타 낙시온 지역 (수렵 화승총 준비)"
        case .hogung: return "달벌마을 북서쪽 호궁"
        case .goldenPigCave: return "청산서원 동쪽 금돼지굴 내부"
        case .musinje: return "황해도 북포 동쪽 무신제"
        case .holbon: return "황해도 화선곡 북서쪽 홀본"
        }
    }

    public var boss: Boss {
        switch self {
        case .serendiaShrine: return .kzarka
        case .valenciaDesert: return .nouver
        case .karandaRidge: return .karanda
        case .scarletSandChamber: return .kutum
        case .quintHill: return .quint
        case .manshaForest: return .muraka
        case .mirumokRuins: return .offin
        case .garmothNest: return .garmoth
        case .vellsRealm: return .vell
        case .naxion: return .rawrRawr
        case .hogung: return .sangoon
        case .goldenPigCave: return .goldenPigKing
        case .musinje: return .uturi
        case .holbon: return .bulgasal
        }
    }
}
