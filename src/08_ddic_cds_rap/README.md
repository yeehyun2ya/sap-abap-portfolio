# 08. DDIC & CDS / RAP (SAP BTP)

ABAP의 데이터 정의 계층을 정리합니다.
전통적 DDIC(Data Dictionary)부터 SAP BTP에서 쓰는 CDS View 3계층과 RAP 구조,
그리고 Fiori 연동까지 다룹니다.

> ⚠️ 이 폴더의 CDS 예제는 **SAP 공식 RAP(Travel) 실습을 따라 학습**하며 정리한 것입니다.
> RAP 앱을 처음부터 독자 설계한 것이 아니라, **CDS 3계층 구조와 어노테이션을 이해·실습**한
> 결과물입니다. BTP 환경 설정·Fiori 실행은 스크린샷으로 증빙 가능합니다.

---

## 1) DDIC (Data Dictionary)

SAP 시스템 안의 **데이터 구조 저장소**. 테이블·뷰·타입·도메인을 중앙에서 정의해 공유합니다.

| 객체 | 역할 |
|------|------|
| Domain | 값의 기술적 속성 (타입·길이·값 범위) |
| Data Element | 도메인 + 의미(라벨·설명) |
| Table | 실제 데이터가 저장되는 물리 테이블 |
| Structure | 저장 없이 형태만 정의 |

> ABAP 코드에서 `TYPE sflight-carrid` 처럼 DDIC 필드를 참조하면 타입 일관성이 유지됩니다.

---

## 2) CDS View 3계층 (RAP)

SAP BTP의 RAP(ABAP RESTful Application Programming Model)에서는
하나의 데이터 모델을 역할별로 3계층으로 나눕니다.

```
DB Table
   ↓
Interface View      ← 업무 의미 부여 (Association, 금액/통화)   → zi_travel.cds
   ↓
Projection View     ← 외부에 공개할 형태로 정리 (노출/숨김)      → zc_travel.cds
   ↓
Metadata Extension  ← UI 표현 정보 분리 (@UI 어노테이션)        → zc_travel_metadata.cds
```

| 계층 | 역할 | 예제 파일 |
|------|------|----------|
| **Interface View** | DB Table에 업무 의미를 입히는 내부 모델 | `zi_travel.cds` |
| **Projection View** | 외부 공개용으로 필드를 추린 모델 | `zc_travel.cds` |
| **Metadata Extension** | "화면에 어떻게 보일지"(@UI)를 분리 | `zc_travel_metadata.cds` |

### 왜 3계층으로 나누는가
- **역할 분리**: 데이터 모델 / 공개 범위 / UI 표현을 각각 분리해 유지보수성 향상
- **재사용성**: Interface View 하나를 여러 앱·OData 서비스·분석이 공유
- Interface View(ZI_)는 DB 구조 변경 시에만, Projection View(ZC_)는 UI 목적 변경 시에만,
  Metadata Extension은 화면 레이아웃 변경 시에만 수정 → 영향 범위 최소화

---

## 3) Metadata Extension 어노테이션

Fiori Elements의 **List Report**(목록 화면)와 **Object Page**(상세 화면)를 어노테이션으로 구성합니다.

| 어노테이션 | 역할 |
|------------|------|
| `@UI.lineItem` | List Report 테이블 **컬럼**으로 표시 |
| `@UI.selectionField` | 상단 **필터 바**에 검색 조건으로 표시 |
| `@UI.dataPoint` | Object Page **헤더**에 핵심 값 표시 |
| `@UI.facet` | Object Page **섹션/그룹** 구성 (헤더·폼·테이블) |
| `@UI.fieldGroup` | 폼 안의 **필드 그룹** 묶음 |
| `@UI.identification` | 폼에 표시할 **식별 필드** |
| `criticality` | 상태값에 따라 **색상 자동 지정** (1빨강·2노랑·3초록) |
| `position` | 표시 순서 (작을수록 왼쪽/위) |

> 같은 필드에 여러 어노테이션을 동시에 붙일 수 있습니다.
> 예: `AgencyID`에 `@UI.lineItem`(컬럼) + `@UI.selectionField`(필터)를 함께 적용.
> `@UI.facet`의 `targetQualifier`와 `@UI.dataPoint`/`@UI.fieldGroup`의 `qualifier`가
> 정확히 일치해야 연결됩니다.

---

## 4) BTP 환경에서 한 작업 (실습)

ERP 연구회 2026-1에서 SAP BTP 환경을 직접 다뤘습니다.

| 작업 | 내용 |
|------|------|
| **Subscription** | BTP에서 필요한 서비스 구독 |
| **Package 등록** | 본인 패키지를 Favorite으로 등록 |
| **Fiori 실행** | List Report 앱을 Fiori Launchpad에서 출력·확인 |
| **BAS** | Business Application Studio 환경 사용 |

> 이 작업들은 코드보다 **환경 설정·실행 위주**라, 결과는 스크린샷으로 남겼습니다.
> (포트폴리오에 캡처를 첨부하면 "BTP 환경을 직접 다뤄봤다"가 더 명확히 드러납니다.)

---

## 예제 파일
- [`zi_travel.cds`](./zi_travel.cds) — Interface View
- [`zc_travel.cds`](./zc_travel.cds) — Projection View
- [`zc_travel_metadata.cds`](./zc_travel_metadata.cds) — Metadata Extension (List Report + Object Page)

## 더 읽기
- 개념 정리: [`docs/cloud_abap_rap_notes.md`](../../docs/cloud_abap_rap_notes.md)
  — Cloud ABAP, Code Push Down, CDS 3계층, RAP 8단계, OData, 선언적 UI

> 기준: ERP 연구회 2026-1 5주차(List Report Annotation) / 6주차(RAP·BAS 복습)
> SAP 공식 RAP(Travel) 튜토리얼 실습 정리.
