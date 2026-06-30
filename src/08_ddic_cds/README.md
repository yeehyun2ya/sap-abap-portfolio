# 08. DDIC & CDS / RAP

ABAP의 데이터 정의 계층을 정리합니다.
전통적 DDIC(Data Dictionary)부터 SAP BTP에서 쓰는 CDS View와 RAP 구조까지 다룹니다.

## 1) DDIC (Data Dictionary)

DDIC는 SAP 시스템 안의 **데이터 구조 저장소**입니다.
테이블·뷰·데이터 타입·도메인 등을 중앙에서 정의해 시스템 전체가 공유합니다.

| 객체 | 역할 |
|------|------|
| Domain | 값의 기술적 속성 (타입·길이·값 범위) |
| Data Element | 도메인 + 의미(라벨·설명) |
| Table | 실제 데이터가 저장되는 물리 테이블 |
| Structure | 저장 없이 형태만 정의 |

> ABAP 코드에서 `TYPE sflight-carrid` 처럼 DDIC 필드를 참조하면,
> 타입을 직접 쓰지 않아도 DDIC 정의를 그대로 따라가 일관성이 유지됩니다.

## 2) CDS View 3계층 (RAP)

SAP BTP의 RAP(ABAP RESTful Application Programming Model)에서는
하나의 데이터 모델을 역할별로 3계층으로 나눕니다.

```
DB Table
   ↓
Interface View      ← 업무 의미 부여 (Association, 금액/통화 등)
   ↓
Projection View     ← 외부에 공개할 형태로 정리 (노출/숨김 결정)
   ↓
Metadata Extension  ← UI 표현 정보 분리 (@UI 어노테이션)
```

| 계층 | 역할 |
|------|------|
| **Interface View** | DB Table에 업무 의미를 입히는 핵심 모델 (내부용) |
| **Projection View** | 앱·서비스에 공개할 필드/Association만 추린 외부 공개 모델 |
| **Metadata Extension** | "화면에 어떻게 보일지"(@UI)를 데이터 모델과 분리해 관리 |

### 왜 나누는가
- **역할 분리**: 데이터 모델 / 공개 범위 / UI 표현을 분리해 유지보수성↑
- **재사용성**: Interface View 하나를 여러 앱·API가 공유

## 3) Metadata Extension 어노테이션 예시

Fiori Elements List Report의 컬럼·필터를 어노테이션으로 지정합니다.

| 어노테이션 | 역할 |
|------------|------|
| `@UI.lineItem` | List Report 테이블 **컬럼**으로 표시 |
| `@UI.selectionField` | 상단 **필터 바**에 검색 조건으로 표시 |
| `position` | 표시 순서 (작을수록 왼쪽/위) |

> 예제 파일: [`zc_travel_metadata.cds`](./zc_travel_metadata.cds)
> 기준: ERP 연구회 2026-1 5주차 (List Report Annotation) / 6주차 (RAP 복습)
