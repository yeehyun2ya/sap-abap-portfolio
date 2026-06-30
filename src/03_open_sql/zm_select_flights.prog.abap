*&---------------------------------------------------------------------*
*& Report Z_SELECT_FLIGHTS
*&---------------------------------------------------------------------*
*& 학습용 예제: Open SQL 조회 / 정렬 / 집계 / 조인
*& 기준: ERP 연구회 2주차 SQL 실습 (SCARR / SPFLI / SFLIGHT)
*&---------------------------------------------------------------------*
REPORT zm_select_flights.

*--------------------------------------------------------------------*
* [예제 1] 단순 조회 + 정렬 + 최고가 1건 읽기
*   - SFLIGHT 에서 항공료(price) 기준 내림차순 정렬 후 첫 행 = 최고가
*--------------------------------------------------------------------*
TYPES: BEGIN OF ty_fare,
         carrid TYPE sflight-carrid,   " 항공사 코드
         connid TYPE sflight-connid,   " 운항 편명
         fldate TYPE sflight-fldate,   " 운항 일자
         price  TYPE sflight-price,    " 항공료
       END OF ty_fare.

DATA: gt_fare TYPE TABLE OF ty_fare,
      gs_fare TYPE ty_fare.

SELECT carrid, connid, fldate, price
  FROM sflight
  INTO CORRESPONDING FIELDS OF TABLE @gt_fare.

SORT gt_fare BY price DESCENDING.        " 비싼 순으로 정렬

READ TABLE gt_fare INTO gs_fare INDEX 1. " 가장 비싼 항공편
IF sy-subrc = 0.
  WRITE: / '최고가 항공편:', gs_fare-carrid, gs_fare-connid, gs_fare-price.
ELSE.
  MESSAGE '데이터 읽기에 실패했습니다.' TYPE 'E'.
ENDIF.

*--------------------------------------------------------------------*
* [예제 2] 조건 조회
*   - 출발 도시가 SINGAPORE 이고 비행시간 2시간(120분) 이상
*--------------------------------------------------------------------*
TYPES: BEGIN OF ty_spfli,
         carrid    TYPE spfli-carrid,
         connid    TYPE spfli-connid,
         cityfrom  TYPE spfli-cityfrom,
         cityto    TYPE spfli-cityto,
         fltime    TYPE spfli-fltime,
       END OF ty_spfli.

DATA: gt_spfli TYPE TABLE OF ty_spfli.

SELECT carrid, connid, cityfrom, cityto, fltime
  FROM spfli
  WHERE cityfrom = 'SINGAPORE'
    AND fltime  >= 120
  INTO CORRESPONDING FIELDS OF TABLE @gt_spfli.

cl_demo_output=>write( gt_spfli ).

*--------------------------------------------------------------------*
* [예제 3] 집계 (GROUP BY + AVG / MAX / MIN)
*   - 항공사(AA/AZ/DL)별 평균 이동거리가 2600 마일 이상인 항공사
*   - HAVING : 그룹 집계 결과에 대한 조건
*--------------------------------------------------------------------*
TYPES: BEGIN OF ty_dist,
         carrid   TYPE spfli-carrid,
         avg_dist TYPE p LENGTH 8 DECIMALS 2,
         max_dist TYPE spfli-distance,
         min_dist TYPE spfli-distance,
       END OF ty_dist.

DATA: gt_dist TYPE TABLE OF ty_dist.

SELECT carrid,
       AVG( distance ) AS avg_dist,
       MAX( distance ) AS max_dist,
       MIN( distance ) AS min_dist
  FROM spfli
  WHERE carrid IN ( 'AA', 'AZ', 'DL' )
  GROUP BY carrid
  HAVING AVG( distance ) >= 2600
  INTO CORRESPONDING FIELDS OF TABLE @gt_dist.

cl_demo_output=>write( gt_dist ).

*--------------------------------------------------------------------*
* [예제 4] INNER JOIN
*   - SCARR(항공사명) + SPFLI(노선) 조인
*   - 두 테이블을 carrid 로 연결
*--------------------------------------------------------------------*
TYPES: BEGIN OF ty_join,
         carrid   TYPE scarr-carrid,
         carrname TYPE scarr-carrname,   " 항공사 명칭 (SCARR)
         connid   TYPE spfli-connid,
         cityfrom TYPE spfli-cityfrom,
         cityto   TYPE spfli-cityto,
       END OF ty_join.

DATA: gt_join TYPE TABLE OF ty_join.

SELECT c~carrid, c~carrname, p~connid, p~cityfrom, p~cityto
  FROM scarr AS c
  INNER JOIN spfli AS p ON c~carrid = p~carrid
  INTO CORRESPONDING FIELDS OF TABLE @gt_join.

cl_demo_output=>display( gt_join ).
