# 05. 모듈화 (Modularization)

코드를 기능 단위로 나눠 재사용성과 가독성을 높이는 방법을 정리합니다.
ABAP에서는 INCLUDE, FORM(Subroutine), Function Module을 사용합니다.

## 세 가지 방식

| 방식 | 용도 | 호출 |
|------|------|------|
| `INCLUDE` | 소스를 여러 파일로 분할 (선언/처리 분리) | `INCLUDE z..._top.` |
| `FORM` (Subroutine) | 프로그램 내부 재사용 로직 | `PERFORM get_data.` |
| Function Module | 프로그램 간 공유 가능한 표준 모듈 | `CALL FUNCTION '...'` |

## INCLUDE 구성 관례

Report Program을 모듈화할 때 자주 쓰는 분할:

| INCLUDE 접미사 | 내용 |
|----------------|------|
| `_TOP` | 전역 선언 (`TABLES`, `DATA`, 화면 정의) |
| `_F01` | FORM 서브루틴 (처리 로직) |
| `_O01` | PBO 모듈 (화면 출력 전) |
| `_I01` | PAI 모듈 (사용자 입력 후) |

> 이 예제는 INCLUDE를 실제 여러 파일로 쪼개는 대신, 학습 편의를 위해
> 한 파일 안에 같은 구조(선언부/서브루틴부)를 주석으로 구분해 담았습니다.

## 메모

- `PERFORM`은 `FORM`을 호출합니다. 파라미터는 `USING`(입력) / `CHANGING`(입출력)으로 전달.
- Function Module은 SE37(또는 ADT)에서 별도로 만들고, 어디서든 `CALL FUNCTION`으로 호출합니다.
- `LVC_FIELDCATALOG_MERGE` 처럼 SAP이 제공하는 표준 Function Module도 많습니다(06장 ALV에서 사용).

> 예제 파일: [`zm_form_function.prog.abap`](./zm_form_function.prog.abap)
