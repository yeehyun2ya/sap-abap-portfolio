// =====================================================================
// Interface View (CDS) - 학습용 예제
//
// RAP CDS 3계층 중 1계층: 업무 데이터 모델의 중심.
// DB Table에 "업무 의미"를 부여하는 핵심 View.
//   - DB Table은 데이터가 저장된 물리 공간일 뿐
//   - Interface View에서 Association(연관관계)·금액/통화 의미를 입힘
//
// 기준: ERP 연구회 2026-1 6주차 RAP 복습 (SAP 공식 RAP Travel 실습 구조 기반)
// 주의: SAP 공식 RAP 튜토리얼을 따라 학습한 구조로, 표준 형태를 정리한 예제입니다.
// =====================================================================

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Interface View (학습용)'
define root view entity ZI_TRAVEL_LEARN
  as select from /dmo/travel    // 표준 학습 데이터 모델 테이블
{
  key travel_id      as TravelID,         // 키 필드

      agency_id      as AgencyID,         // 여행사
      customer_id    as CustomerID,       // 고객

      begin_date     as BeginDate,        // 여행 시작일
      end_date       as EndDate,          // 여행 종료일

      // 금액 필드 + 통화 코드 연결 (@Semantics 로 업무 의미 부여)
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee    as BookingFee,       // 예약 수수료
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price    as TotalPrice,       // 총액
      currency_code  as CurrencyCode,     // 통화 코드

      overall_status as OverallStatus,    // 전체 상태

      // 관리용 메타 필드
      created_by     as CreatedBy,
      last_changed_at as LocalLastChangedAt
}
