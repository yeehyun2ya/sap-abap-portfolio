@Metadata.layer: #CORE
// 메타데이터 레이어를 CORE로 지정 (확장 레이어 중 가장 기본 레벨)
//
// 학습용 예제: Metadata Extension (Fiori Elements 어노테이션)
// 기준: ERP 연구회 2026-1 — SAP 공식 RAP(Travel) 튜토리얼 실습 정리
//
// 다루는 어노테이션:
//   @UI.lineItem        : List Report 테이블 컬럼
//   @UI.selectionField  : 필터 바 검색 조건
//   @UI.dataPoint       : 헤더 데이터 포인트 (criticality 색상)
//   @UI.facet           : Object Page 섹션/그룹 구성
//   @UI.fieldGroup      : 폼 필드 그룹
//   @UI.identification  : 폼 표시 필드

annotate entity ZC_TRAVEL_LEARN with
{
  //-------------------------------------------------------------
  // Object Page 헤더 + 섹션 구성 (facet)
  //-------------------------------------------------------------
  @UI.facet: [
    // 헤더: 총액 데이터 포인트
    { id: 'HeaderPrice',  purpose: #HEADER,
      type: #DATAPOINT_REFERENCE, position: 10,
      targetQualifier: 'PriceData' },
    // 헤더: 상태 데이터 포인트
    { id: 'HeaderStatus', purpose: #HEADER,
      type: #DATAPOINT_REFERENCE, position: 20,
      targetQualifier: 'StatusData' },
    // 본문 섹션: General Information (하위 폼·그룹을 묶는 컨테이너)
    { id: 'GeneralInfo', label: 'General Information',
      type: #COLLECTION, position: 10 },
    // 본문: 식별 폼
    { id: 'GeneralForm', label: 'General',
      type: #IDENTIFICATION_REFERENCE, purpose: #STANDARD,
      parentId: 'GeneralInfo', position: 10 },
    // 본문: 날짜 필드 그룹
    { id: 'DatesGroup', label: 'Dates',
      type: #FIELDGROUP_REFERENCE, purpose: #STANDARD,
      parentId: 'GeneralInfo', position: 20,
      targetQualifier: 'DatesGroup' },
    // 본문: 가격 필드 그룹
    { id: 'PricesGroup', label: 'Prices',
      type: #FIELDGROUP_REFERENCE, purpose: #STANDARD,
      parentId: 'GeneralInfo', position: 30,
      targetQualifier: 'PricesGroup' }
  ]

  //-------------------------------------------------------------
  // 필드별 어노테이션
  //-------------------------------------------------------------
  @UI.lineItem: [{ position: 10 }]
  TravelID;

  @UI.lineItem:       [{ position: 20 }]
  @UI.selectionField: [{ position: 10 }]   // 컬럼 + 필터 동시 적용
  AgencyID;

  @UI.lineItem:       [{ position: 30 }]
  @UI.selectionField: [{ position: 20 }]
  CustomerID;

  @UI.lineItem:    [{ position: 40 }]
  @UI.identification: [{ position: 10 }]
  @UI.fieldGroup:  [{ qualifier: 'DatesGroup', position: 10 }]
  BeginDate;

  @UI.lineItem:   [{ position: 50 }]
  @UI.fieldGroup: [{ qualifier: 'DatesGroup', position: 20 }]
  EndDate;

  @UI.lineItem:   [{ position: 60 }]
  @UI.fieldGroup: [{ qualifier: 'PricesGroup', position: 10 }]
  BookingFee;

  // 총액: 헤더 데이터 포인트로도 노출 (qualifier = facet의 targetQualifier 와 일치)
  @UI.lineItem:   [{ position: 70 }]
  @UI.fieldGroup: [{ qualifier: 'PricesGroup', position: 20 }]
  @UI.dataPoint:  { qualifier: 'PriceData', title: 'Total Price' }
  TotalPrice;

  // 상태: criticality 로 색상 자동 지정 (1=빨강 2=노랑 3=초록)
  @UI.lineItem:       [{ position: 80, criticality: 'OverallStatus' }]
  @UI.selectionField: [{ position: 30 }]
  @UI.dataPoint:      { qualifier: 'StatusData', title: 'Status' }
  OverallStatus;

  @UI.lineItem: [{ position: 90 }]
  LocalLastChangedAt;
}
