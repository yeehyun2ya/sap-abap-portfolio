// =====================================================================
// Projection View (CDS) - 학습용 예제
//
// RAP CDS 3계층 중 2계층: 외부에 공개할 형태를 정리하는 View.
// Interface View를 그대로 다 노출하지 않고,
// 앱·서비스에서 쓸 필드만 추려 "외부 공개용 모델"로 가공.
//   - 어떤 필드를 숨길지
//   - 어떤 이름·구조로 서비스에 제공할지
//
// 기준: ERP 연구회 2026-1 6주차 RAP 복습 (SAP 공식 RAP Travel 실습 구조 기반)
// 주의: 학습 정리용 예제입니다.
// =====================================================================

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Projection View (학습용)'
@Metadata.allowExtensions: true    // Metadata Extension(@UI 분리)을 허용
define root view entity ZC_TRAVEL_LEARN
  provider contract transactional_query
  as projection on ZI_TRAVEL_LEARN     // Interface View를 투영
{
  key TravelID,

      AgencyID,
      CustomerID,

      BeginDate,
      EndDate,

      BookingFee,
      TotalPrice,
      CurrencyCode,

      OverallStatus,

      LocalLastChangedAt
      // CreatedBy 등 내부 메타 필드는 외부에 노출하지 않음 (의도적으로 제외)
}
