# 우두머리 벨 (BossBell)

검은사막 월드 우두머리 시간표 · 부캐 배치 · 1차/2차 사전 알림 iOS 앱.

## 주요 기능 (v1)
- **다가오는 우두머리 카운트다운**: 현재 출현 중인 보스와 다음 출현 보스, 위치, 남은 시간을 실시간으로 확인
- **권역별 주간 시간표**: 국가/권역마다 다른 시간표를 반영해 **한국(KR) · 북미(NA) · 유럽(EU)** 지원 (기기 시간대 자동 변환)
- **위치별 부캐 배치**: 14개 우두머리 출현 위치마다 캐릭터 배치 등록 (캐릭터 이름·클래스·메모 모두 선택 입력)
- **보스별 1차·2차 사전 알림**: 보스마다 `X분 전` 1차·2차 로컬 알림 설정 (iOS 64건 제한을 고려해 다가오는 최대 60건 자동 동기화, 알림 문구에 배치 캐릭터 표시)

## 프로젝트 구조 (Tuist + Clean Architecture)
- `Sources/Domain`: 우두머리·위치·권역 시간표·카운트다운 계산·알림 플래너 (순수 Swift)
- `Sources/Data`: `UserDefaults` 저장소 및 `UNUserNotificationCenter` 로컬 알림 스케줄러
- `Sources/Presentation`: SwiftUI 화면 및 `@Observable` 뷰모델
- `Sources/App`: 앱 진입점 및 의존성 조립 (`AppContainer`)
- `Tests/DomainTests`, `Tests/DataTests`: 단위 테스트
- `docs/v2-ideas.md`: v2 아이디어(우두머리별 댓글·실시간 제보, 위젯/Live Activities, 원격 시간표 등)

## 로컬 실행 (macOS + Xcode)
```bash
mise install
tuist generate
tuist test
```
