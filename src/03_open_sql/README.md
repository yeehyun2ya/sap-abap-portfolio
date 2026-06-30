# 03. DB 조회 (Open SQL)

Open SQL로 SAP DB 테이블에서 데이터를 읽어 내부 테이블에 담는 방법을 정리합니다.
단순 조회부터 조건·집계·조인까지 다룹니다.

## 사용한 표준 학습 테이블

| 테이블 | 내용 |
|--------|------|
| `SCARR` | 항공사 (Carrier) |
| `SPFLI` | 운항 일정 (Flight schedule) |
| `SFLIGHT` | 운항 정보 (Flight) |
| `MARA` | 자재 마스터 (Material) |

## 핵심 구문

| 목적 | 구문 |
|------|------|
| 전체 조회 | `SELECT * FROM t INTO TABLE @gt.` |
| 조건 | `WHERE field = @lv_value` / `field IN @s_range` |
| 정렬 | `ORDER BY field` |
| 집계 | `MAX( ) MIN( ) AVG( ) COUNT( )` + `GROUP BY` |
| 필드명 매핑 | `INTO CORRESPONDING FIELDS OF TABLE` |
| 조인 | `INNER JOIN ... ON ...` |

## 메모

- **신 문법(New Syntax)**: `SELECT` 절에서 필드를 콤마(`,`)로 구분하고, 변수 앞에 `@`(이스케이프)를 붙입니다.
  구 문법은 콤마 없이 띄어쓰기로 필드를 나열합니다. 둘을 섞으면 문법 오류가 납니다.
- **`CORRESPONDING FIELDS OF`**: 필드명이 같은 것끼리 자동 매핑. 별칭(`AS`)으로 이름을 맞춰주면 편리합니다.
- **`INTO TABLE` vs `INTO`**: 여러 행은 내부 테이블(`INTO TABLE`), 한 행은 구조체(`INTO`)로 받습니다.

> 예제 파일: [`zm_select_flights.prog.abap`](./zm_select_flights.prog.abap)
