# AI 프로젝트 템플릿

이 저장소는 사람이 프로젝트를 이해하고 실행하기 위한 기본 문서와, AI coding agent가 안정적으로 작업하기 위한 기준 문서를 함께 제공한다. 기능 단위 문서는 `specs/`에 모으고, 중요한 기술 결정은 `adr/`에 남긴다.

## 구조

```text
project-root/
├── AGENTS.md
├── README.md
├── docs/
├── specs/
├── adr/
├── .github/
├── scripts/
├── src/
└── tests/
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
