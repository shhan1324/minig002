# Little Loom: Cozy Knit Puzzle (Flutter / Android Clone & Rebuild)

> Google Play의 **Little Loom: Cozy Knit Puzzle** (`com.gamepyong.littleloom`) 컨셉을 참고해 기획·구현하는 Flutter 기반 Android 슬라이딩 니트 퍼즐 프로젝트입니다.

## 게임 개요

**Little Loom: Cozy Knit Puzzle**은 직조기(Loom) 위에서 스티치의 행(Row)과 열(Column) 전체를 밀어 목표 도안과 일치시키는 차분한 슬라이딩 퍼즐 게임입니다. 완성한 패턴은 마을 동물 친구들에게 건네는 선물이 됩니다.

- **개발/참고 출처**: Google Play 등록 정보 기준 개발사 `Game Pyong`
- **장르**: Cozy Sliding Puzzle / Offline Casual
- **플랫폼**: Android (Flutter) — Windows 데스크톱에서도 실행 가능
- **패키지명**: `com.shhan.minig002`
- **개발 환경**: Flutter 3.50.3 stable / Dart 3.14.3

## 주요 기능 (원작 기준 스펙)

- **슬라이딩 직조 메카닉**: 행/열 단위 순환 이동으로 파스텔 스티치 배열을 목표 패턴에 맞춤 — 드래그 중 실시간 추적 + 손 뗀 후 스르륵 안착하는 스냅 애니메이션으로 자연스러운 조작감 제공
- **캠페인 구성**:
  - 2년·계절 흐름 기반 핸드메이드 패턴 **120종** (현재 30종 구현)
  - 홀리데이 챕터 **4종** (랜턴 테마부터 달빛 퀼트까지)
- **추가 모드**:
  - **Daily Pattern**: 매일 갱신되는 일일 도안
  - **Free Knit**: 제한 없이 즐기는 자유 편물 모드
- **스트레스 프리 UX**: 타이머 없음, 무르기(Undo), 힌트, 리플레이, 일시정지 → 메인 메뉴 즉시 복귀
- **아트 & 사운드**: 소프트 픽셀 아트, 뮤직박스 왈츠풍 BGM
- **오프라인 & 저장**: 네트워크 없이 플레이 가능, 진행 상황 자동 저장
- **수익화 / 프라이버시 참고**: 광고 포함 구조, 스토어 고지 기준 별도 개인정보 수집 없음(전송 구간 암호화)

## 프로젝트 구조

```text
lib/
├── main.dart                       # 앱 진입점 — 첫 실행 시 튜토리얼, 이후 스테이지 선택으로 분기
├── app/                            # 라우팅, 테마, 앱 진입점 (예정)
├── data/                             # 로컬 저장소(Drift/SQLite), 패턴 로더, 설정 (예정)
├── game/
│   ├── core/
│   │   ├── puzzle_board.dart       # StitchColor(18종)/ShiftDirection 모델, 행·열 wrap-around 슬라이드 규칙, 완료 판정
│   │   ├── game_state.dart         # ChangeNotifier 기반 게임 상태 (이동 횟수, Undo 히스토리, 초기화, 샘플 레벨)
│   │   ├── stage_data.dart         # 30개 스테이지 정적 정의 (목표 보드 + 결정적 스크램블 무브 → 항상 풀 수 있음 보장)
│   │   ├── game_progress.dart      # SharedPreferences 기반 스테이지별 최고 이동 횟수 저장/잠금 해제 판정
│   │   └── tutorial_prefs.dart     # 첫 실행 튜토리얼 열람 여부 영구 저장
│   └── render/                     # Flame 또는 CustomPainter 기반 직조기/스티치 렌더링 (예정)
├── features/
│   ├── campaign/                   # 120 패턴 & 4개 홀리데이 챕터 (예정)
│   ├── daily/                      # 시드 기반 일일 패턴 (예정)
│   └── free_knit/                  # 자유 편물 모드 (예정)
└── ui/
    ├── game_screen.dart            # 플레이 화면 — 스와이프 보드, 목표 프리뷰, 이동 횟수, 무르기/초기화, 완성 다이얼로그
    ├── stage_select_screen.dart    # 스테이지 선택 — 진행률 헤더, 잠금/해제, 최고 기록 표시
    ├── tutorial_screen.dart        # 첫 실행 3페이지 스와이프 튜토리얼 (건너뛰기 가능)
    ├── puzzle_board_widget.dart    # 인터랙티브 퍼즐 보드 + 목표 패턴 미리보기 — 드래그 실시간 추적(축 잠금),
    │                                 # wrap-around 중복 렌더링, 220ms 스냅 애니메이션, 실(SVG) 텍스처 렌더링
    └── theme.dart                  # 스티치 색상 → Flutter Color 매핑 + 색상 → SVG 에셋 경로 매핑 (fallback 포함)
assets/
├── patterns/                       # 레벨 JSON (그리드 크기, 초기/목표 상태, 동물 선물 메타데이터) — 예정(빈 디렉터리)
├── sprites/yarn/                    # 실 yarn SVG 텍스처 11종 (blue, brown, dark_blue, green, light_blue,
│                                     #   light_green, orange, pink, purple, red, yellow) — flutter_svg로 렌더링
└── audio/                            # 뮤직박스 왈츠 루프 및 니팅 SFX — 예정(빈 디렉터리)
test/
├── asset_bundle_test.dart          # yarn SVG 11종 에셋 번들 회귀 테스트 (rootBundle 로드 검증)
├── core_rules_test.dart            # 행/열 회전 wrap-around, 완료 판정 단위 테스트
└── widget_test.dart                # 게임 화면 위젯 테스트 (보드 렌더링, 스와이프 조작, 초기화 복원)
```

## 현재 구현 상태 (Current Status)

- ✅ **코어 규칙 엔진** (`lib/game/core/`): 행/열 wrap-around 슬라이드, 목표 패턴 일치 판정, 이동 횟수 카운팅, Undo 히스토리, 초기 보드 복원
- ✅ **30개 스테이지 캠페인** (`lib/game/core/stage_data.dart`): 3x3부터 시작해 점진적으로 커지는 보드, 결정적 스크램블 무브 기반 (항상 풀 수 있음 보장)
- ✅ **진행률 저장 & 잠금 해제** (`game_progress.dart`, `stage_select_screen.dart`): SharedPreferences에 스테이지별 최고 이동 횟수 기록, 이전 스테이지 클리어 시 다음 스테이지 잠금 해제, 진행률 헤더 표시
- ✅ **첫 실행 튜토리얼** (`tutorial_screen.dart`, `tutorial_prefs.dart`): 3페이지 스와이프 인트로, 한 번 보면 다시 안 나옴
- ✅ **플레이 가능한 게임 화면** (`lib/ui/game_screen.dart`): 스와이프 제스처로 행·열을 밀어 퍼즐을 푸는 인터랙티브 보드, 목표 패턴 프리뷰, 이동 횟수 표시, 무르기/초기화 버튼, 완성 시 축하 다이얼로그
- ✅ **드래그 실시간 추적 + 스냅 애니메이션** (`lib/ui/puzzle_board_widget.dart`): 드래그 중 손가락을 따라 행/열이 실시간 이동(축 잠금 방식), 경계 넘을 때 wrap-around 중복 렌더링, 손 뗀 후 220ms 스냅(임계값 이상이면 1칸 안착 + 이동 커밋, 미만이면 제자리 복귀)
- ✅ **실 yarn SVG 텍스처 렌더링** (`flutter_svg`): 스티치마다 실제 실 무늬 SVG를 `SvgPicture.asset`으로 렌더링, 에셋 로드 실패 시 파스텔 단색 `Container`로 graceful fallback
- ✅ **파스텔 테마** (`lib/ui/theme.dart`): 18종 `StitchColor` → Flutter Color 매핑 + 11종 yarn SVG 에셋 경로 매핑 (유사 색상 별칭 처리 포함)
- ✅ **테스트**: 코어 규칙 단위 테스트 + 위젯 테스트(스와이프 시뮬레이션 포함) + 에셋 번들 회귀 테스트 전부 통과, `flutter analyze` 경고 0건

### 알려진 주의사항 (Gotcha)

- **pubspec 에셋 선언은 하위 폴더를 자동 포함하지 않음**: `- assets/sprites/`처럼 부모 디렉터리를 선언해도 그 안의 `yarn/` 서브폴더 파일은 번들되지 않음. 실제 동작이 확인된 방식은 `- assets/sprites/yarn/`처럼 **리프(leaf) 디렉터리를 직접 선언**하는 것. `test/asset_bundle_test.dart`가 이 회귀를 잡아줌
- `assets/patterns/`, `assets/audio/`는 pubspec에 선언되어 있으나 현재 빈 디렉터리(예정)

## 주요 의존성

| 패키지 | 용도 |
|---|---|
| `flutter_svg` | yarn 스티치 SVG 텍스처 렌더링 (`SvgPicture.asset`) — **사용 중** |
| `shared_preferences` | 진행 상황(스테이지별 최고 기록)·튜토리얼 열람 여부 로컬 저장 — **사용 중** |
| `material_ui` | Material 기반 UI 구성 요소 (Flutter 3.47+ 에서 `flutter/material.dart` 대체) — **사용 중** |
| `provider` | 상태 관리 (pubspec 선언됨, 코드 미사용 — 예정) |
| `cupertino_icons` | iOS 스타일 아이콘 (기본 템플릿 포함) |

## 시작하기 (Getting Started)

### 사전 요구사항
- Flutter SDK 3.50.x stable 이상 (Dart 3.14+)
- Android Studio / VS Code (Flutter 플러그인 설치)
- Android 실행 시: 연결된 Android 기기 또는 에뮬레이터 (`flutter devices`로 확인)

### 설치 및 실행
1. 저장소 클론 및 패키지 설치
   ```bash
   flutter pub get
   ```
2. 앱 실행 (기기/에뮬레이터 또는 데스크톱)
   ```bash
   flutter run
   # 특정 플랫폼: flutter run -d windows / flutter run -d chrome
   ```
3. 테스트 실행
   ```bash
   flutter test
   ```

> **주의**: pubspec.yaml의 에셋 선언을 바꾼 후에는 반드시 **전체 리빌드**(`flutter run` 재실행)가 필요함 — 핫 리로드만으로는 에셋 번들이 갱신되지 않음.

## 개발 로드맵 (Roadmap)
- [x] **Phase 1**: 프로젝트 초기 세팅 및 아키텍처 구성
- [x] **Phase 2**: 코어 게임 규칙(행/열 슬라이드, 상태 검증) 및 단위 테스트 구현
- [x] **Phase 3**: UI 및 직조기 렌더링 (CustomPainter / Flame) 구현 — *기본 스와이프 보드 UI + 드래그 실시간 추적/스냅 애니메이션 + SVG yarn 텍스처 완료, 렌더링 고도화 예정*
- [x] **Phase 4**: 캠페인 모드 및 레벨 데이터 구현 — *30개 스테이지(하드코딩 Dart) + 진행률 저장/잠금 해제 완료. JSON 레벨 로더(`assets/patterns/`)는 예정*
- [ ] **Phase 5**: 일일 패턴 및 자유 편물 모드 확장

