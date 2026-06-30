# 04. 선택 화면 (Selection Screen)

리포트 실행 시 사용자에게 조회 조건을 입력받는 화면을 구성하는 방법을 정리합니다.

## 핵심 구문

| 구문 | 설명 |
|------|------|
| `PARAMETERS p_x TYPE ...` | 단일 값 입력 필드 |
| `SELECT-OPTIONS s_x FOR field` | 범위/복수 값 입력 (Low~High, 다중) |
| `INITIALIZATION` | 화면 표시 **전** 초기값 설정 이벤트 |
| `AT SELECTION-SCREEN` | 사용자 입력 **검증** 이벤트 |
| `START-OF-SELECTION` | 본 처리 시작 이벤트 |

## SELECT-OPTIONS 의 내부 구조

`SELECT-OPTIONS`는 아래 4개 필드를 가진 범위 테이블입니다.

| 필드 | 의미 | 예시 |
|------|------|------|
| `sign` | 포함/제외 | `I`(Include) / `E`(Exclude) |
| `option` | 연산자 | `EQ` `BT`(Between) `GE` ... |
| `low` | 시작값 | `0017` |
| `high` | 끝값 | `0064` |

## 메모

- `INITIALIZATION`에서 초기값을 넣으면 화면에 기본값이 채워진 채로 떠서 사용성이 좋아집니다.
- 범위(BT)를 초기값으로 주려면 `sign='I'`, `option='BT'`, `low`, `high`를 채운 뒤 `APPEND` 합니다.
- 이벤트 실행 순서: `INITIALIZATION` → (화면 표시) → `AT SELECTION-SCREEN` → `START-OF-SELECTION`.

> 예제 파일: [`zm_selection_screen.prog.abap`](./zm_selection_screen.prog.abap)
