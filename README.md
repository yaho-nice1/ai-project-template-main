# AI 프로젝트 템플릿

이 저장소는 사람이 프로젝트를 이해하고 실행하기 위한 기본 문서와, AI coding agent가 안정적으로 작업하기 위한 기준 문서를 함께 제공한다. 기능 단위 문서는 `specs/`에 모으고, 중요한 기술 결정은 `adr/`에 남긴다.

## 구조

```text
project-root/
├── AGENTS.md                         # AI coding agent가 반드시 따라야 할 작업 규칙이다.
├── README.md                         # 사람이 프로젝트를 이해하고 실행하기 위한 기본 문서다.
│
├── docs/                             # 프로젝트 전체 기준 문서를 모아두는 곳이다.
│   ├── architecture.md               # 시스템 구조, 계층, 데이터 흐름을 설명한다.
│   ├── coding-rules.md               # 코드 스타일, SQL 규칙, 네이밍 규칙을 정의한다.
│   ├── data-contracts.md             # 테이블, 컬럼, 키, 허용값, downstream 영향을 정의한다.
│   ├── testing-guide.md              # 테스트 명령어와 변경 유형별 필수 테스트를 정의한다.
│   ├── deployment.md                 # 배포 절차, 환경별 차이, 롤백 방법을 정의한다.
│   ├── troubleshooting.md            # 자주 발생하는 문제와 해결 방법을 정리한다.
│   └── data-quality-rules.md         # row count, null, duplicate 등 데이터 품질 기준을 정의한다.
│
├── specs/                            # 기능 또는 작업 단위 문서를 관리하는 곳이다.
│   ├── _template/                    # 새 기능을 시작할 때 복사해서 쓰는 기본 템플릿이다.
│   │   ├── spec.md                   # 요구사항, 배경, 범위, 제외 범위를 정의하는 템플릿이다.
│   │   ├── plan.md                   # 구현 전략, Allowed Files, 리스크를 정의하는 템플릿이다.
│   │   ├── tasks.md                  # 작업을 작은 단위로 나누는 템플릿이다.
│   │   ├── acceptance-tests.md       # 완료 기준, 자동 테스트, 수동 검증 기준을 정의하는 템플릿이다.
│   │   └── change-log.md             # 변경 내용, 변경 이유, 테스트 결과를 기록하는 템플릿이다.
│   │
│   └── feature-name/                 # 실제 기능 또는 변경 작업의 문서 묶음이다.
│       ├── spec.md                   # 해당 기능이 무엇을 해야 하는지 정의한다.
│       ├── plan.md                   # 해당 기능을 어떻게 구현할지 정의한다.
│       ├── tasks.md                  # 해당 기능을 작은 작업 단위로 나눈다.
│       ├── acceptance-tests.md       # 해당 기능이 완료됐는지 판단하는 기준을 정의한다.
│       └── change-log.md             # 해당 기능에서 실제로 바뀐 내용과 이유를 기록한다.
│
├── adr/                              # 중요한 기술적 의사결정을 기록하는 곳이다.
│   ├── 0001-template.md              # ADR 작성 형식을 정의하는 템플릿이다.
│   └── 0002-some-decision.md         # 실제 아키텍처 결정 기록 예시다.
│
├── .github/                          # GitHub 협업 규칙을 관리하는 곳이다.
│   └── pull_request_template.md      # PR에서 변경 목적, 범위, 테스트, 리스크를 검증한다.
│
├── scripts/                          # 반복 작업과 검증 명령어를 자동화하는 곳이다.
│   ├── init-feature.sh               # specs/_template을 복사해 새 기능 문서 폴더를 만든다.
│   ├── run_tests.sh                  # 프로젝트의 기본 테스트를 한 번에 실행한다.
│   ├── validate_schema.py            # 스키마나 데이터 계약 위반 여부를 검증한다.
│   └── compare_model_output.py       # 데이터 변경 전후 결과를 비교한다.
│
├── src/                              # 실제 애플리케이션, 서비스, 파이프라인 코드가 있는 곳이다.
└── tests/                            # unit test, integration test, regression test가 있는 곳이다.
```

## 시작하기

1. `docs/architecture.md`에서 시스템 구조를 확인한다.
2. `docs/coding-rules.md`에서 코드와 SQL 작성 규칙을 확인한다.
3. `docs/data-contracts.md`에서 테이블, 컬럼, 키, 허용값, downstream 영향을 확인한다.
4. 새 기능은 `scripts/init-feature.sh <feature-name>`으로 `specs/`에 문서 묶음을 만든다.
5. 중요한 선택과 트레이드오프는 `adr/`에 기록한다.

## 개발 규칙

- 애플리케이션 소스 코드는 `src/`에 둔다.
- 테스트 코드는 `tests/`에 둔다.
- 유틸리티와 자동화 스크립트는 `scripts/`에 둔다.
- Pull Request는 `.github/pull_request_template.md`를 사용한다.

## 문서 안내

- `docs/architecture.md`: 시스템 구조, 계층, 데이터 흐름
- `docs/coding-rules.md`: 코드 스타일, SQL 규칙, 네이밍 규칙
- `docs/data-contracts.md`: 테이블, 컬럼, 키, 허용값, downstream 영향
- `docs/testing-guide.md`: 테스트 명령어와 변경 유형별 필수 테스트
- `docs/deployment.md`: 배포 절차, 환경별 차이, 롤백 방법
- `docs/troubleshooting.md`: 자주 발생하는 문제와 해결 방법
- `docs/data-quality-rules.md`: row count, null, duplicate 등 데이터 품질 기준

## 기본 명령

```bash
./scripts/init-feature.sh feature-name
./scripts/run_tests.sh
python3 scripts/validate_schema.py
python3 scripts/compare_model_output.py
```
