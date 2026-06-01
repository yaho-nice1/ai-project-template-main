# 데이터 품질 규칙

## 목적

row count, null, duplicate 등 데이터 품질 기준을 정의한다.

## 기본 품질 기준

| 항목 | 기준 | 실패 시 조치 |
| --- | --- | --- |
| row count | 변경 전후 예상 범위 안에 있어야 한다 | 원인 분석 후 spec change-log에 기록 |
| null | 필수 컬럼에는 null이 없어야 한다 | source와 변환 로직 확인 |
| duplicate | key 기준 중복이 없어야 한다 | 중복 제거 규칙 확인 |
| 허용값 | 정의된 enum 또는 범위 안에 있어야 한다 | data-contracts 갱신 또는 데이터 수정 |

## 검증 항목

- row count 변화율:
- 필수 컬럼 null count:
- primary key duplicate count:
- foreign key orphan count:
- 날짜 또는 시간 범위:

## 기록 위치

기능별 데이터 품질 검증 결과는 `specs/<feature-name>/acceptance-tests.md` 또는 `change-log.md`에 기록한다.
