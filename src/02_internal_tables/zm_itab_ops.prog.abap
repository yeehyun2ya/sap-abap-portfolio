*&---------------------------------------------------------------------*
*& Report Z_ITAB_OPS
*&---------------------------------------------------------------------*
*& 학습용 예제: 내부 테이블 CRUD
*&   선언 / APPEND / LOOP / READ / SORT / MODIFY / DELETE / INSERT
*& 기준: ERP 연구회 1주차 회원 정보 실습
*&---------------------------------------------------------------------*
REPORT zm_itab_ops.

*--------------------------------------------------------------------*
* 구조체 타입 + 내부 테이블 선언
*   STANDARD TABLE : 기본 테이블 (인덱스 접근 가능, 중복 허용)
*   WITH NON-UNIQUE KEY : 키 명시 + 중복 허용
*--------------------------------------------------------------------*
TYPES: BEGIN OF ty_member,
         member_id TYPE i,
         name      TYPE c LENGTH 10,
         role      TYPE c LENGTH 10,
       END OF ty_member.

DATA: gs_member TYPE ty_member,
      gt_member TYPE STANDARD TABLE OF ty_member WITH NON-UNIQUE KEY role.

*--------------------------------------------------------------------*
* 1. APPEND : 구조체에 값을 담고 -> 추가 -> CLEAR (반복)
*    CLEAR 를 빼먹으면 이전 행 값이 남아 다음 행에 섞임
*--------------------------------------------------------------------*
gs_member-member_id = 1.
gs_member-name      = '백종호'.
gs_member-role      = '학회장'.
APPEND gs_member TO gt_member.
CLEAR gs_member.

gs_member-member_id = 2.
gs_member-name      = '정성균'.
gs_member-role      = '학회원'.
APPEND gs_member TO gt_member.
CLEAR gs_member.

gs_member-member_id = 3.
gs_member-name      = '오윤서'.
gs_member-role      = '학회원'.
APPEND gs_member TO gt_member.
CLEAR gs_member.

*--------------------------------------------------------------------*
* 2. SORT : member_id 기준 내림차순 정렬
*--------------------------------------------------------------------*
SORT gt_member BY member_id DESCENDING.

*--------------------------------------------------------------------*
* 3. READ : 첫 번째 행 읽기 + sy-subrc 로 성공/실패 분기
*--------------------------------------------------------------------*
READ TABLE gt_member INTO gs_member INDEX 1.
IF sy-subrc = 0.
  WRITE: / '첫 행 읽기 성공:', gs_member-name, gs_member-role.
ELSE.
  MESSAGE '데이터 읽기에 실패했습니다.' TYPE 'E'.
ENDIF.

*--------------------------------------------------------------------*
* 4. MODIFY : 조건에 맞는 행의 특정 필드만 수정
*    TRANSPORTING role -> role 필드만 갱신
*--------------------------------------------------------------------*
CLEAR gs_member.
gs_member-role = '전학회장'.
MODIFY gt_member FROM gs_member TRANSPORTING role WHERE name = '백종호'.

*--------------------------------------------------------------------*
* 5. DELETE : 조건에 맞는 행 삭제
*--------------------------------------------------------------------*
DELETE gt_member WHERE name = '백종호'.

*--------------------------------------------------------------------*
* 6. INSERT : 특정 위치(INDEX)에 행 삽입
*--------------------------------------------------------------------*
CLEAR gs_member.
gs_member-member_id = 4.
gs_member-name      = '방성하'.
gs_member-role      = '학회원'.
INSERT gs_member INTO gt_member INDEX 2.

*--------------------------------------------------------------------*
* 7. LOOP : 전체 순회하며 출력 (sy-tabix = 현재 인덱스)
*--------------------------------------------------------------------*
LOOP AT gt_member INTO gs_member.
  WRITE: / sy-tabix, gs_member-member_id, gs_member-name, gs_member-role.
ENDLOOP.

* 최종 결과를 보기 좋게 출력
cl_demo_output=>display( gt_member ).
