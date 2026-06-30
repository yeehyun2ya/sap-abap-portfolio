# 01. 기본 문법 (Basics)

ABAP의 가장 기본이 되는 변수 선언, 데이터 타입, 구조체(Structure),
조건문, 반복문, 그리고 출력 방법을 정리합니다.

## 핵심 개념

| 개념 | 문법 | 설명 |
|------|------|------|
| 변수 선언 | `DATA lv_x TYPE i.` | 타입을 명시해 변수 선언 |
| 문자 타입 길이 | `TYPE c LENGTH 3` | 문자형은 길이 지정 |
| 구조체 | `TYPES: BEGIN OF ... END OF.` | 여러 필드를 묶은 사용자 타입 |
| 필드 접근 | `구조체-필드명` | 하이픈(`-`)으로 접근 |
| 조건문 | `IF / ELSEIF / ELSE / ENDIF` | 분기 처리 |
| 반복문 | `DO ... ENDDO`, `WHILE ... ENDWHILE` | 반복 |
| 출력 | `WRITE`, `cl_demo_output=>display( )` | 콘솔/데모 출력 |

## 메모

- `cl_demo_output=>display( )` 는 `WRITE` 보다 결과를 보기 좋게 출력해주는 클래스 메서드입니다.
  내부 테이블·구조체를 표 형태로 깔끔하게 보여줘서 학습·디버깅에 편리합니다.
- 문자 타입(`c`)은 길이를 지정하지 않으면 기본 1자리이므로, 한글 이름 등은 `LENGTH`를 충분히 줘야 합니다.

> 예제 파일: [`zm_basics_demo.prog.abap`](./zm_basics_demo.prog.abap)
