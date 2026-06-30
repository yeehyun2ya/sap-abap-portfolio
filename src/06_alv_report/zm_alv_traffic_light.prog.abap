*&---------------------------------------------------------------------*
*& Report Z_ALV_TRAFFIC_LIGHT
*&---------------------------------------------------------------------*
*& 학습용 예제: ALV Grid + 신호등(Traffic Light)
*&   탑승률에 따라 상태 컬럼에 빨강/노랑/초록 아이콘 표시
*& 기준: ERP 연구회 신호등 ALV 실습 (원본: ZM_176_PRACTICE_04)
*&
*& 구성: 학습 편의상 한 파일에 TOP/PBO/PAI/FORM 영역을 주석으로 구분.
*&       실제로는 INCLUDE 4개로 분리하고 Screen 100 / PF-STATUS S100 /
*&       Titlebar T100 을 SE80 또는 ADT 에서 별도로 생성해야 합니다.
*&---------------------------------------------------------------------*
REPORT zm_alv_traffic_light.

*======================================================================*
* [TOP] 선언부
*======================================================================*
TABLES sflight.
INCLUDE <icon>.   " SAP 아이콘 상수 모음 (신호등 아이콘 사용 위해 선언)

" 출력용 구조체: SFLIGHT 필드 + 신호등(light) + 탑승률(rate)
TYPES: BEGIN OF ty_sflight,
         carrid   TYPE sflight-carrid,
         connid   TYPE sflight-connid,
         fldate   TYPE sflight-fldate,
         seatsmax TYPE sflight-seatsmax,   " 최대 좌석
         seatsocc TYPE sflight-seatsocc,   " 예약 좌석
         light    TYPE c LENGTH 4,         " 신호등 컬럼 (아이콘 코드)
         rate     TYPE p DECIMALS 0,       " 탑승률(%)
         price    TYPE sflight-price,
       END OF ty_sflight.

DATA: gt_sflight TYPE TABLE OF ty_sflight,
      gs_sflight TYPE ty_sflight.

SELECT-OPTIONS s_carrid FOR sflight-carrid.

" 화면/ALV 관련 변수
DATA: ok_code    LIKE sy-ucomm,
      go_docking TYPE REF TO cl_gui_docking_container,
      go_grid    TYPE REF TO cl_gui_alv_grid,
      gt_fcat    TYPE lvc_t_fcat,
      gs_layout  TYPE lvc_s_layo.

*======================================================================*
* 프로그램 시작
*======================================================================*
START-OF-SELECTION.
  PERFORM get_data.
  CALL SCREEN 100.

*======================================================================*
* [O01 = PBO] 화면 출력 전 처리
*======================================================================*
MODULE status_0100 OUTPUT.
  SET PF-STATUS 'S100'.
  SET TITLEBAR  'T100'.
ENDMODULE.

MODULE set_alv OUTPUT.
  IF go_grid IS INITIAL.
    " 1. 컨테이너 + 그리드 생성
    CREATE OBJECT go_docking
      EXPORTING
        repid     = sy-repid
        dynnr     = sy-dynnr
        side      = go_docking->dock_at_top
        extension = 2000.

    CREATE OBJECT go_grid
      EXPORTING
        i_parent = go_docking.

    PERFORM build_fieldcat.   " 2. 필드 카탈로그 구성

    " 3. 레이아웃
    gs_layout = VALUE #( zebra      = 'X'
                         cwidth_opt = 'X'
                         grid_title = '항공편 좌석 현황' ).

    " 4. 최초 출력
    go_grid->set_table_for_first_display(
      EXPORTING
        is_layout       = gs_layout
      CHANGING
        it_outtab       = gt_sflight
        it_fieldcatalog = gt_fcat ).
  ELSE.
    go_grid->refresh_table_display( ).
  ENDIF.
ENDMODULE.

*======================================================================*
* [I01 = PAI] 사용자 입력 후 처리
*======================================================================*
MODULE exit INPUT.
  CASE ok_code.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'EXIT' OR 'CANC'.
      LEAVE PROGRAM.
  ENDCASE.
ENDMODULE.

*======================================================================*
* [F01] 서브루틴
*======================================================================*

*--------------------------------------------------------------------*
* FORM get_data : 데이터 조회 + 탑승률 계산 + 신호등 값 세팅
*--------------------------------------------------------------------*
FORM get_data.
  DATA lv_rate TYPE p DECIMALS 0.

  SELECT * FROM sflight
    WHERE carrid IN @s_carrid
    ORDER BY carrid, connid
    INTO CORRESPONDING FIELDS OF TABLE @gt_sflight.

  LOOP AT gt_sflight INTO gs_sflight.
    " 탑승률 계산 (0으로 나누기 방지)
    IF gs_sflight-seatsmax > 0.
      lv_rate = gs_sflight-seatsocc / gs_sflight-seatsmax * 100.
    ELSE.
      lv_rate = 0.
    ENDIF.
    gs_sflight-rate = lv_rate.

    " 신호등 값 세팅
    IF lv_rate >= 80.
      gs_sflight-light = icon_green_light.    " 초록: 탑승률 높음
    ELSEIF lv_rate >= 50.
      gs_sflight-light = icon_yellow_light.   " 노랑: 보통
    ELSE.
      gs_sflight-light = icon_red_light.      " 빨강: 낮음
    ENDIF.

    MODIFY gt_sflight FROM gs_sflight.
  ENDLOOP.
ENDFORM.

*--------------------------------------------------------------------*
* FORM build_fieldcat : 필드 카탈로그 자동 생성 + 커스텀 컬럼 + 한글화
*--------------------------------------------------------------------*
FORM build_fieldcat.
  DATA ls_fcat TYPE lvc_s_fcat.

  " 1. SFLIGHT 구조 기준 자동 생성
  CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
    EXPORTING
      i_structure_name       = 'SFLIGHT'
    CHANGING
      ct_fieldcat            = gt_fcat
    EXCEPTIONS
      inconsistent_interface = 1
      program_error          = 2
      OTHERS                 = 3.

  " 2. 커스텀 컬럼(LIGHT, RATE) 수동 추가
  CLEAR ls_fcat.
  ls_fcat-fieldname = 'LIGHT'.
  ls_fcat-coltext   = '상태'.
  ls_fcat-icon      = 'X'.       " 아이콘으로 렌더링
  ls_fcat-just      = 'C'.
  ls_fcat-outputlen = 5.
  APPEND ls_fcat TO gt_fcat.

  CLEAR ls_fcat.
  ls_fcat-fieldname = 'RATE'.
  ls_fcat-coltext   = '탑승률(%)'.
  ls_fcat-just      = 'C'.
  ls_fcat-outputlen = 8.
  APPEND ls_fcat TO gt_fcat.

  " 3. 컬럼명 한글화 + 불필요 컬럼 숨김
  "    ASSIGNING : 복사본(INTO)이 아닌 원본을 직접 수정 (포인터 방식)
  LOOP AT gt_fcat ASSIGNING FIELD-SYMBOL(<fs_fcat>).
    CASE <fs_fcat>-fieldname.
      WHEN 'CARRID'.   <fs_fcat>-coltext = '항공사'.
      WHEN 'CONNID'.   <fs_fcat>-coltext = '편명'.
      WHEN 'FLDATE'.   <fs_fcat>-coltext = '날짜'.
      WHEN 'SEATSMAX'. <fs_fcat>-coltext = '최대좌석'.
      WHEN 'SEATSOCC'. <fs_fcat>-coltext = '예약좌석'.
      WHEN 'RATE'.     <fs_fcat>-coltext = '탑승률(%)'.
      WHEN 'PRICE'.    <fs_fcat>-coltext = '매출'. <fs_fcat>-currency = 'USD'.
      WHEN 'LIGHT'.    <fs_fcat>-coltext = '상태'. <fs_fcat>-icon = 'X'.
      WHEN OTHERS.     <fs_fcat>-no_out = 'X'.   " 나머지 컬럼 숨김
    ENDCASE.
  ENDLOOP.
ENDFORM.
