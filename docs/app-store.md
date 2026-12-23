# App Store 1.0.0 제출 자료

## 기본 정보

- 이름: 우두머리 벨
- 부제: 월드 우두머리 시간표 · 부캐 알림
- 번들 ID: `com.2sem.bossbell`
- 카테고리: 유틸리티 (`UTILITIES`)
- 연령 등급: 4+
- 개인정보 처리방침 URL: https://2sem.github.io/bdo-boss-alert-ios/privacy.html (원문 `docs/privacy.html`, GitHub Pages 활성화 후 노출)
- 지원 URL: https://github.com/2sem/bdo-boss-alert-ios/issues
- 마케팅 URL: https://github.com/2sem/bdo-boss-alert-ios
- 앱 개인정보 (App Privacy): **데이터 수집 안 함** (`Resources/App/PrivacyInfo.xcprivacy`에 `NSPrivacyAccessedAPICategoryUserDefaults` / `CA92.1`만 선언). 모든 설정·부캐 정보는 기기 내부에만 저장됩니다.
- 추적 (ATT): 아니요 (광고·분석 SDK 없음)
- 암호화 규정 (`ITSAppUsesNonExemptEncryption`): `false` (`Project.swift` 설정 완료)

## 설명

월드 우두머리 출현 시간표, 위치별 부캐 배치, 1차·2차 사전 알림을 한눈에 관리하는 도우미 앱입니다.

- 다가오는 우두머리 카운트다운: 지금 출현 중인 보스와 다음 출현 보스를 실시간 카운트다운으로 확인
- 권역별 주간 시간표: 한국(KR)·북미(NA)·유럽(EU) 서버별 시간표 내장, 기기 로컬 시간대 자동 변환
- 14종 우두머리 정보: 크자카·누베르·카란다·쿠툼·귄트·무라카·오핀·가모스·벨·라우라우·산군·금돼지왕·우투리·불가살 이미지와 출현 위치 안내
- 위치별 부캐 배치: 각 보스 출현 지역에 배치한 부캐 이름·클래스·메모를 자유롭게(모두 선택 입력) 기록
- 보스별 1차·2차 사전 알림: 보스마다 원하는 분 전(1~120분) 1차·2차 로컬 알림 설정, 알림 본문에 배치한 부캐 정보 함께 표시

모든 설정과 부캐 정보는 기기 내부에만 저장되며, 별도의 회원가입이나 서버 전송 없이 동작합니다.

※ 본 앱은 비공식 팬 메이드 유틸리티 앱입니다.

## 키워드

검은사막,우두머리,월드보스,보스알림,보스시간표,크자카,가모스,벨,부캐,레이드

## 버전 및 브랜치 정책

- 버전 `1.0.0` (`MARKETING_VERSION`), 빌드 `1` (`CURRENT_PROJECT_VERSION`) — `Project.swift`에서 관리
- 릴리즈 브랜치: `1.0.0` (Apple App Store 심사 승인 전까지 `main`에 머지하지 않고 유지, 심사 수정 사항도 `1.0.0` 브랜치에 반영)

## 앱 아이콘

- `Resources/App/Assets.xcassets/AppIcon.appiconset/AppIcon.png` (1024×1024, RGB, 알파 없음)
- 원본 벡터: `scripts/app-icon.svg`

## 스크린샷 (iPhone 6.9형, 1320×2868)

`docs/app-store-screenshots/iphone-6.9/`에 6.9형 스크린샷을 넣으면 `fastlane upload` 시 `ko` 로케일로 자동 업로드됩니다.

## 배포 (fastlane)

`fastlane/Fastfile`은 `sodeuk-gongje-helper-ios`와 동일한 `setup` / `upload` 레인을 사용합니다.
(2026년 12월 GitHub Actions CI 한도 정책에 따라 CI 워크플로는 포함하지 않았습니다.)

### App Store Connect 수동 설정 항목 (최초 1회)

1. App Store Connect에서 앱 생성 (`com.2sem.bossbell`, 이름 `우두머리 벨`)
2. GitHub Pages 활성화 (Settings → Pages → `main` 또는 `docs/` 폴더) 또는 개인정보 처리방침 URL 연결
3. 연령 등급 설문(4+), 앱 심사 연락처, 가격(무료), 앱 개인정보("데이터 수집 안 함") 게시
4. Apple Distribution 인증서 및 `com.2sem.bossbell` App Store 프로비저닝 프로파일 준비
5. `1.0.0` 브랜치에서 Archive 및 TestFlight / App Store 제출

### fastlane 환경 변수

| 이름 | 내용 |
|---|---|
| `APPLE_TEAM_ID` | 개발자 팀 ID |
| `IOS_KEY_PATH` | App Store Connect API 키 JSON 경로 |
| `IOS_CERT_PATH` / `IOS_CERT_PWD` | Apple Distribution 인증서 `.p12` 경로 / 비밀번호 |
| `IOS_KEYCHAIN` / `IOS_KEYCHAIN_PWD` | 임시 키체인 이름 / 비밀번호 |
| `IOS_PROFILE_PATH` / `PROFILE_NAME` | App Store 프로비저닝 프로파일 경로 / 이름 |
| `IOS_IPA_PATH` | 아카이브된 `.ipa` 경로 |
| `IS_RELEASING` | `"true"`면 App Store 심사 제출, 그 외 TestFlight 업로드 |
