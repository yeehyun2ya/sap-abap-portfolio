# Cloud ABAP & RAP 학습 정리

> SAP 공식 RAP 튜토리얼(Travel 앱)을 따라 실습하며 정리한 학습 노트입니다.
> 코드를 따라 구현하는 데 그치지 않고, "왜 이런 구조인가"를 이해하기 위해 핵심 개념을 정리했습니다.
> 기준: ERP 연구회 2026-1 BTP/RAP 스터디.

---

## 1. Classic ABAP vs Cloud ABAP

| 구분 | Classic ABAP | Cloud ABAP |
|------|--------------|------------|
| 개발 환경 | SAP GUI (SE80) | ADT · BAS · BTP |
| 화면 | Dynpro · ALV 직접 개발 | Fiori Elements · UI Annotation |
| 데이터 모델 | Table 중심 | CDS View 중심 |
| 서비스 | Function Module · RFC | OData Service |
| 개발 철학 | 화면·로직을 직접 구현 | 표준 모델 기반 확장 |

핵심 이동: **백엔드(ADT)가 데이터를 OData로 제공하고, 프론트(BAS/VS Code)가 그 서비스를 소비해 화면을 구성**하는 분리 구조로 바뀜.

---

## 2. Code Push Down ("Code to Data")

전통 방식은 DB에서 데이터를 끌어와 ABAP 서버에서 계산했지만(Data to Code),
S/4HANA는 HANA DB가 빠르므로 **연산을 DB Layer로 내려보냄(Code to Data)**.

- 기존: 데이터 전부 끌어와 가공 → 네트워크·메모리 부하 ↑
- HANA: DB에서 집계까지 끝내고 결과만 받음 → AS ABAP은 가벼워짐

> CDS View를 DB Layer에서 정의하는 이유가 바로 이것. HANA의 In-Memory + Column Store + 병렬처리 덕분에 집계가 빠름.

---

## 3. CDS View — 단순 SQL View가 아니다

CDS View는 데이터를 단순 조회하는 SQL View가 아니라, **업무 의미를 가진 데이터 모델**.
DB Table의 원시 데이터를 Fiori/OData/분석/ABAP에서 재사용 가능하도록 비즈니스 관점으로 정리한 것.

| | 일반 SQL View | CDS View |
|---|---|---|
| 담는 것 | SELECT 결과 | SELECT + 의미 정보 |
| 컬럼 설명 | 없음 | 라벨·단위·통화 정의 |
| 관계 표현 | JOIN만 | Association (의미적 관계) |
| 화면 정보 | 없음 | Annotation으로 UI 힌트 |

### JOIN vs Association
- **JOIN**: 무조건 두 테이블을 다 읽음 (고객 이름 필요 없어도 KNA1까지 읽음)
- **Association**: "필요할 때만 따라가는 길"만 정의 → 필요할 때만 조인 (성능·유연성 ↑)

> 비유: JOIN = 친구를 항상 데려옴 / Association = 주소만 저장 → 필요할 때만 데려옴

---

## 4. RAP 8단계 흐름

RAP(RESTful Application Programming Model) = OData 서비스 + Fiori UI를 ABAP으로 체계적으로 만드는 방법론.

| 단계 | 구성요소 | 역할 | 접두사 |
|------|----------|------|--------|
| 1 | DB Table | 데이터 저장 (DDIC) | |
| 2 | Interface View | 데이터 모델 정의 | `ZI_` |
| 3 | Projection View | UI용 필드 필터링 | `ZC_` |
| 4 | Metadata Extension | UI 어노테이션 분리 | |
| 5 | Behavior Definition | CRUD·액션 정의 (BDEF) | |
| 6 | Service Definition | 외부 노출 엔티티 지정 | |
| 7 | Service Binding | OData V2/V4 퍼블리시 | |
| 8 | Fiori Elements | 자동 생성 UI | |

### 왜 2·3·4를 나누는가
- **Interface View(ZI_)**: DB 구조 변경 시에만 수정 — "건물 설계도"
- **Projection View(ZC_)**: UI 목적 변경 시에만 수정 — "층별 평면도"
- **Metadata Extension**: 화면 레이아웃 변경 시에만 수정 — "인테리어 도면"

→ 합쳐놓으면 DB 컬럼 하나 바꿀 때 UI까지 영향. 분리 = 유지보수성.

---

## 5. OData

= 웹에서 데이터를 주고받는 표준 프로토콜. "DB 쿼리를 URL로 표현하는 웹 표준".

| 문법 | 의미 | SQL 대응 |
|------|------|----------|
| `$filter` | 조건 검색 | WHERE |
| `$select` | 특정 컬럼 | SELECT |
| `$orderby` | 정렬 | ORDER BY |
| `$top` / `$skip` | 상위 N / 건너뛰기 | LIMIT / OFFSET |
| `$expand` | 연관 데이터 | JOIN 느낌 |

- **V2**: XML 중심, 레거시 Fiori
- **V4**: JSON 중심, Draft·Analytical 지원 → RAP·신규 Fiori 표준

> Service Binding이 "OData 출판 버튼". 이 단계까지 와야 URL이 생기고 Fiori가 접근 가능.

---

## 6. 선언적 UI (Fiori Elements)

화면을 직접 그리는 게 아니라 **"어떻게 보일지 선언"**하면 프레임워크가 화면을 자동 생성.

```
@UI.lineItem: [{ position: 10 }]      → 테이블 컬럼으로 표시
TravelID;

@UI.selectionField: [{ position: 10 }] → 필터 바 검색조건으로 표시
CustomerID;
```

| 장점 | 단점 |
|------|------|
| 생산성 (2주 → 반나절) | 유연성 제한 (프레임워크 패턴 안에서만) |
| 일관성 (자동 디자인 가이드라인) | 특이한 커스터마이징 어려움 |
| 유지보수성 (숫자 하나로 컬럼 이동) | 내부 동작 모르면 디버깅 난이도 |
| 관심사 분리 (UI/데이터/저장 계층 분리) | 어노테이션 학습 곡선 |

> SAP 전략: 90% 표준 화면은 Fiori Elements(선언적), 10% 특수 화면만 SAPUI5 Freestyle(직접 코딩).
> "어떻게(How)"가 아닌 "무엇을(What)" — React, Terraform, SQL과 같은 현대 개발의 큰 흐름.

---

## 7. annotate view vs annotate entity

| | annotate view | annotate entity |
|---|---|---|
| 대상 | CDS View (조회용 투영) | CDS Entity (DB 직접 매핑) |
| 용도 | UI 표현 (Fiori Elements) | 데이터 모델·비즈니스 로직 |
| 레이어 | Consumption View (ZC_) | Interface Entity (ZI_, ZR_) |

> UI 어노테이션은 항상 Consumption View(ZC_)에 `annotate view`로 붙이는 것이 SAP 모범 사례.
> entity는 데이터 구조, view는 그 데이터를 UI에 어떻게 보여줄지.

---

## 핵심 한 줄 정리

> RAP은 **DB Table → CDS View(ZI_→ZC_) → BDEF → Service → OData → Fiori** 흐름으로,
> 데이터 모델·서비스·화면을 계층 분리해 만드는 방법론이다.
> Fiori Elements는 화면을 그리지 않고 "어떻게 보일지"를 어노테이션으로 선언한다.
