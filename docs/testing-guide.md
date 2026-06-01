# 테스트 가이드

## 목적

테스트 명령어와 변경 유형별 필수 테스트를 정의한다.

## 기본 명령

```bash
./scripts/run_tests.sh
```

## 변경 유형별 필수 테스트

| 변경 유형 | 필수 테스트 |
| --- | --- |
| 순수 로직 변경 | unit test |
| DB 또는 스키마 변경 | schema validation, migration test |
| 데이터 변환 변경 | row count, null, duplicate, regression test |
| API 변경 | contract test, integration test |
| 배포 설정 변경 | smoke test, rollback check |

## 수동 검증

자동 테스트로 확인하기 어려운 항목은 `specs/<feature-name>/acceptance-tests.md`에 수동 검증 절차와 결과를 기록한다.

## 실패 시 처리

1. 실패 테스트 이름과 원인을 기록한다.
2. 기능 변경 때문인지 테스트 보정이 필요한지 구분한다.
3. 데이터 변경이면 샘플과 row count를 함께 확인한다.
