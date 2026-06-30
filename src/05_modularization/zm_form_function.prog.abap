*&---------------------------------------------------------------------*
*& Report Z_FORM_FUNCTION
*&---------------------------------------------------------------------*
*& 학습용 예제: 모듈화 (INCLUDE 구조 / FORM 서브루틴 / Function Module)
*& 기준: ERP 연구회 2025-1 5주차 실습 2 (INCLUDE + Subroutine)
*&
*& 실제 프로젝트에서는 아래 [TOP]/[F01] 부분을 별도 INCLUDE 파일로 분리합니다.
*&   INCLUDE z_form_function_top.   " 선언부
*&   INCLUDE z_form_function_f01.   " 서브루틴부
*& 여기서는 학습 편의상 한 파일에 주석으로 구분해 담았습니다.
*&---------------------------------------------------------------------*
REPORT zm_form_function.

*======================================================================*
* [TOP INCLUDE 영역] 전역 선언
*======================================================================*
TABLES sflight.

DATA: gt_sflight TYPE TABLE OF sflight,
      gv_count   TYPE i.

PARAMETERS:     p_carrid LIKE sflight-carrid.
SELECT-OPTIONS: s_connid FOR  sflight-connid.

*======================================================================*
* 이벤트 블록
*======================================================================*
INITIALIZATION.
  p_carrid = 'AA'.

START-OF-SELECTION.
  PERFORM get_data.              " FORM 호출 (조회)
  PERFORM count_rows  USING  gt_sflight   " USING : 입력 전달
                      CHANGING gv_count.  " CHANGING : 결과 반환

END-OF-SELECTION.
  PERFORM write_data.

*======================================================================*
* [F01 INCLUDE 영역] FORM 서브루틴
*======================================================================*

*--------------------------------------------------------------------*
* FORM get_data : 화면 입력 조건으로 DB 조회
*--------------------------------------------------------------------*
FORM get_data.
  SELECT * FROM sflight
    WHERE carrid =  p_carrid
      AND connid IN s_connid
    INTO CORRESPONDING FIELDS OF TABLE @gt_sflight.
ENDFORM.

*--------------------------------------------------------------------*
* FORM count_rows : 내부 테이블 행 수 계산
*   USING    pt_tab  -> 입력(읽기) 파라미터
*   CHANGING pv_cnt  -> 입출력(결과 반환) 파라미터
*--------------------------------------------------------------------*
FORM count_rows USING    pt_tab TYPE STANDARD TABLE
                CHANGING pv_cnt TYPE i.
  DESCRIBE TABLE pt_tab LINES pv_cnt.   " 행 수를 pv_cnt 에 담음
ENDFORM.

*--------------------------------------------------------------------*
* FORM write_data : 결과 출력 + 표준 Function Module 호출 예시
*   GUI_POPUP 대신 간단한 메시지로 행 수 안내
*--------------------------------------------------------------------*
FORM write_data.
  WRITE: / '조회된 행 수:', gv_count.

  " 표준 Function Module 호출 예시 (현재 날짜/시간 확인)
  DATA: lv_date TYPE sy-datum.
  CALL FUNCTION 'RP_CALC_DATE_IN_INTERVAL'
    EXPORTING
      date      = sy-datum
      days      = 7
      months    = 0
      years     = 0
    IMPORTING
      calc_date = lv_date.
  WRITE: / '오늘로부터 7일 후:', lv_date.

  cl_demo_output=>display( gt_sflight ).
ENDFORM.
