# 02. 내부 테이블 (Internal Table)

내부 테이블은 프로그램 실행 중 메모리에 데이터를 행 단위로 담는 ABAP의 핵심 자료구조입니다.
선언부터 추가·조회·정렬·수정·삭제·삽입까지의 기본 조작을 정리합니다.

## 핵심 조작

| 동작 | 구문 | 설명 |
|------|------|------|
| 선언 | `DATA gt TYPE STANDARD TABLE OF ty WITH NON-UNIQUE KEY ...` | 표준 테이블 선언 |
| 추가 | `APPEND gs TO gt.` | 마지막 줄에 추가 |
| 순회 | `LOOP AT gt INTO gs. ... ENDLOOP.` | 한 행씩 읽기 |
| 조회 | `READ TABLE gt INTO gs INDEX n.` | 특정 행 읽기 |
| 정렬 | `SORT gt BY field [ASCENDING\|DESCENDING].` | 정렬 |
| 수정 | `MODIFY gt FROM gs TRANSPORTING f WHERE ...` | 조건부 수정 |
| 삭제 | `DELETE gt WHERE ...` | 조건부 삭제 |
| 삽입 | `INSERT gs INTO gt INDEX n.` | 특정 위치 삽입 |

## 메모

- **`CLEAR`의 중요성**: 구조체에 값을 담아 `APPEND` 한 뒤 다음 행을 담기 전 `CLEAR gs.`로 비워야
  이전 값이 남지 않습니다. 비우지 않으면 채우지 않은 필드에 직전 값이 그대로 섞입니다.
- **`NON-UNIQUE KEY`**: 키를 명시하되 중복을 허용. STANDARD TABLE은 UNIQUE KEY를 쓸 수 없습니다.
- **`sy-subrc`**: `READ TABLE` 성공 시 0, 실패 시 0이 아님. 읽기 성공/실패 분기에 사용.
- **`sy-tabix`**: LOOP 안에서 현재 행의 인덱스를 담는 시스템 필드.

> 예제 파일: [`zm_itab_ops.prog.abap`](./zm_itab_ops.prog.abap)
