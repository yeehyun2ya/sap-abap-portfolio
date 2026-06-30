@Metadata.layer: #CORE
// 메타데이터 레이어를 CORE로 지정 (확장 레이어 중 가장 기본 레벨)
//
// 학습용 예제: Metadata Extension (Fiori List Report 어노테이션)
// 기준: ERP 연구회 2026-1 5주차 (Refine the List Report with Annotations)
//
// 대상: Travel projection view 에 UI 표현 정보를 입히는 어노테이션 파일
// (실제 view 이름/필드는 학습 시스템에서 생성된 것을 기준으로 함)

annotate entity ZC_TRAVEL_LEARN with
{
  // @UI.lineItem      : List Report 테이블의 컬럼으로 표시
  // @UI.selectionField: 상단 필터 바의 검색 조건으로 표시
  // position          : 표시 순서 (숫자가 작을수록 왼쪽/위)

  @UI.lineItem: [{ position: 10 }]
  TravelID;

  @UI.lineItem:       [{ position: 20 }]
  @UI.selectionField: [{ position: 10 }]   // 필터 바 1번째
  AgencyID;

  @UI.lineItem:       [{ position: 30 }]
  @UI.selectionField: [{ position: 20 }]   // 필터 바 2번째
  CustomerID;

  @UI.lineItem: [{ position: 40 }]
  BeginDate;

  @UI.lineItem: [{ position: 50 }]
  EndDate;

  @UI.lineItem: [{ position: 60 }]
  BookingFee;

  @UI.lineItem: [{ position: 70 }]
  TotalPrice;

  @UI.lineItem: [{ position: 80 }]
  OverallStatus;

  @UI.lineItem: [{ position: 90 }]
  LocalLastChangedAt;
}
