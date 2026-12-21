# Little Loom: Cozy Knit Puzzle (Flutter / Android Clone & Rebuild)

> Google Play의 **Little Loom: Cozy Knit Puzzle** (`com.gamepyong.littleloom`) 컨셉을 참고해 기획·구현하는 Flutter 기반 Android 슬라이딩 니트 퍼즐 프로젝트입니다.

## 게임 개요

**Little Loom: Cozy Knit Puzzle**은 직조기(Loom) 위에서 스티치의 행(Row)과 열(Column) 전체를 밀어 목표 도안과 일치시키는 차분한 슬라이딩 퍼즐 게임입니다. 완성한 패턴은 마을 동물 친구들에게 건네는 선물이 됩니다.

- **개발/참고 출처**: Google Play 등록 정보 기준 개발사 `Game Pyong`
- **장르**: Cozy Sliding Puzzle / Offline Casual
- **플랫폼**: Android (Flutter)
- **패키지명**: `com.shhan.minig002`

## 주요 기능 (원작 기준 스펙)

- **슬라이딩 직조 메카닉**: 행/열 단위 순환 이동으로 파스텔 스티치 배열을 목표 패턴에 맞춤
- **캠페인 구성**:
  - 2년·계절 흐름 기반 핸드메이드 패턴 **120종**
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
├── app/                  # 라우팅, 테마, 앱 진입점
├── data/                 # 로컬 저장소(Drift/SQLite), 패턴 로더, 설정
├── game/
│   ├── core/             # 순수 Dart 보드 모델, 행/열 슬라이드 규칙, 솔버/검증기
│   └── render/           # Flame 또는 CustomPainter 기반 직조기/스티치 렌더링
├── features/
│   ├── campaign/         # 120 패턴 & 4개 홀리데이 챕터
│   ├── daily/            # 시드 기반 일일 패턴
│   └── free_knit/        # 자유 편물 모드
└── ui/                   # 타이틀, 마을 선물 도감, 일시정지/힌트/클리어 모달
assets/
├── patterns/             # 레벨 JSON (그리드 크기, 초기/목표 상태, 동물 선물 메타데이터)
├── sprites/              # 픽셀 스티치, 직조기 프레임, 동물 일러스트
└── audio/                # 뮤직박스 왈츠 루프 및 니팅 SFX
test/
├── core_rules_test.dart  # 행/열 회전, Undo, 완료 판정 단위 테스트
└── patterns_solver_test.dart # 전체 레벨 JSON 클리어 가능성 검증
```

## 시작하기 (Getting Started)

### 사전 요구사항
- Flutter SDK (최신 Stable 버전 권장)
- Android Studio / VS Code (Flutter 플러그인 설치)

### 설치 및 실행
1. 저장소 클론 및 패키지 설치
   ```bash
   flutter pub get
   ```
2. 앱 실행
   ```bash
   flutter run
   ```
3. 테스트 실행
   ```bash
   flutter test
   ```

## 개발 로드맵 (Roadmap)
- [ ] **Phase 1**: 프로젝트 초기 세팅 및 아키텍처 구성
- [ ] **Phase 2**: 코어 게임 규칙(행/열 슬라이드, 상태 검증) 및 단위 테스트 구현
- [ ] **Phase 3**: UI 및 직조기 렌더링 (CustomPainter / Flame) 구현
- [ ] **Phase 4**: 캠페인 모드 및 레벨 JSON 로더 구현
- [ ] **Phase 5**: 일일 패턴 및 자유 편물 모드 확장

