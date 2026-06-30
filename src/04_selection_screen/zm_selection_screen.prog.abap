*&---------------------------------------------------------------------*
*& Report Z_SELECTION_SCREEN
*&---------------------------------------------------------------------*
*& 학습용 예제: Selection Screen
*&   PARAMETERS / SELECT-OPTIONS / INITIALIZATION / 이벤트 구조
*& 기준: ERP 연구회 2025-1 5주차 실습 1
*&---------------------------------------------------------------------*
REPORT zm_selection_screen.

TABLES sflight.   " 화면 입력 필드 타입 참조용 선언

DATA: gt_sflight TYPE TABLE OF sflight.

*--------------------------------------------------------------------*
* 선택 화면 정의
*   p_carrid : 항공사 코드 단일 입력
*   s_connid : 운항 편명 복수/범위 입력
*--------------------------------------------------------------------*
PARAMETERS:     p_carrid LIKE sflight-carrid.
SELECT-OPTIONS: s_connid FOR  sflight-connid.

*--------------------------------------------------------------------*
* INITIALIZATION : 화면이 뜨기 전에 실행 -> 초기값 세팅
*   carrid 초기값 = AA
*   connid 초기값 = 0017 ~ 0064 범위(BT)
*--------------------------------------------------------------------*
INITIALIZATION.
  p_carrid = 'AA'.

  s_connid-sign   = 'I'.    " Include
  s_connid-option = 'BT'.   " Between (범위)
  s_connid-low    = '0017'.
  s_connid-high   = '0064'.
  APPEND s_connid.

*--------------------------------------------------------------------*
* AT SELECTION-SCREEN : 입력값 검증 시점 (여기서는 통과만)
*--------------------------------------------------------------------*
AT SELECTION-SCREEN.

*--------------------------------------------------------------------*
* START-OF-SELECTION : 본 처리 시작 -> 입력 조건으로 DB 조회
*--------------------------------------------------------------------*
START-OF-SELECTION.
  SELECT * FROM sflight
    WHERE carrid =  p_carrid
      AND connid IN s_connid
    INTO CORRESPONDING FIELDS OF TABLE @gt_sflight.

*--------------------------------------------------------------------*
* END-OF-SELECTION : 처리 종료 -> 결과 출력
*--------------------------------------------------------------------*
END-OF-SELECTION.
  cl_demo_output=>display( gt_sflight ).
