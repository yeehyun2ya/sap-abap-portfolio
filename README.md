# SAP ABAP Portfolio

> 2024–2026 ERP 연구회 활동 중 학습한 SAP ABAP을 주제별로 정리한 포트폴리오입니다.
> ABAP 기초 문법부터 ALV, Selection Screen, 그리고 SAP BTP의 CDS까지 다룹니다.

작성자: **김이현** · 경영정보학과

이 레포는 **abapGit 형식**으로 구성되어, SAP 시스템과 직접 동기화할 수 있습니다.
(`/src/` 하위를 주제별 폴더로 정리 · `FOLDER_LOGIC: PREFIX`)

---

## 이 레포는 무엇인가

명지대학교 ERP 연구회에서 **4학기(2024-2 ~ 2026-1)** 동안 진행한 SAP ABAP 실습을
복습 차원에서 주제별로 다시 정리한 자료입니다.

수업·스터디에서 작성한 코드를 표준적인 형태로 다듬고 주석을 보강해,
"어떤 개념을 어떤 문법으로 구현하는지"가 한눈에 보이도록 구성했습니다.

> ⚠️ **이 레포는 실제 운영 코드가 아니라 학습 정리용 예제입니다.**
> SAP 표준 학습 테이블(SFLIGHT, SPFLI, SCARR, MARA 등)을 기준으로 작성했으며,
> ALV·화면 관련 코드는 SAP 시스템(SE80 / ADT) 위에서만 실행됩니다.

---

## 학습 트랙 (4학기 흐름)

| 학기 | 주제 | 비고 |
|------|------|------|
| 2024-2 | ABAP 입문 — 변수·구조체·내부 테이블 | 기초 다지기 |
| 2025-1 | Report Program 심화 — INCLUDE/Subroutine, Selection Screen, JOIN | 자재관리(MM) 테이블 활용 |
| 2025-2 | ABAP 기초 복습 + SAP **FI/CO** 모듈 | 개발 + 업무 지식 |
| 2026-1 | Open SQL · ALV · **BTP/RAP/CDS/Fiori** | 최신 스택 |

---

## 주제 목차

| # | 폴더 | 주제 | 핵심 키워드 |
|---|------|------|------------|
| 01 | [src/01_basics](./src/01_basics) | 기본 문법 | `DATA` · `TYPES` · 조건문 · 반복문 · `cl_demo_output` |
| 02 | [src/02_internal_tables](./src/02_internal_tables) | 내부 테이블 | `APPEND` · `READ` · `SORT` · `MODIFY` · `DELETE` · `INSERT` |
| 03 | [src/03_open_sql](./src/03_open_sql) | DB 조회 | `SELECT` · `JOIN` · 집계 · `CORRESPONDING FIELDS OF` |
| 04 | [src/04_selection_screen](./src/04_selection_screen) | 선택 화면 | `PARAMETERS` · `SELECT-OPTIONS` · `INITIALIZATION` |
| 05 | [src/05_modularization](./src/05_modularization) | 모듈화 | `INCLUDE` · `FORM`(Subroutine) · Function Module |
| 06 | [src/06_alv_report](./src/06_alv_report) | ALV 리포트 | `CL_GUI_ALV_GRID` · Field Catalog · 신호등 |
| 08 | [src/08_ddic_cds_rap](./src/08_ddic_cds_rap) | DDIC & CDS / RAP | Data Dictionary · CDS 3계층 · Metadata Extension · BTP/Fiori |
| — | [docs/sap_modules_fi_co.md](./docs/sap_modules_fi_co.md) | SAP 모듈 개념 | FI(재무회계) · CO(관리회계) 업무 정리 |
| — | [docs/cloud_abap_rap_notes.md](./docs/cloud_abap_rap_notes.md) | Cloud ABAP & RAP | Code Push Down · CDS 3계층 · RAP 8단계 · OData · 선언적 UI |

> 01~08은 ABAP **개발** 역량, `docs/`는 SAP **업무·아키텍처 이해**를 정리한 부록입니다.

---

## 학습 환경

| 항목 | 내용 |
|------|------|
| 플랫폼 | SAP S/4HANA (학습 시스템) / SAP BTP |
| 개발 도구 | SAP GUI (SE80) · ABAP Development Tools (ADT, Eclipse) |
| 언어 | ABAP (구·신 문법 혼용) / ABAP CDS |
| 형상 관리 | abapGit (SAP ↔ GitHub 연동) |
| 표준 학습 테이블 | SFLIGHT · SPFLI · SCARR · MARA · MARD · MAKT |

---

## abapGit 으로 SAP 시스템에 가져오기

이 레포는 abapGit 직렬화 형식을 따릅니다. SAP 시스템에서 아래 순서로 가져올 수 있습니다.

1. ADT(Eclipse) 또는 SAP GUI에서 abapGit 실행
2. **New Online Repository** → 이 레포 URL 입력
3. 가져올 **패키지(Z...)** 지정 → Pull
4. 활성화(Activate)

> `FOLDER_LOGIC`이 `PREFIX`라, `/src/` 아래 주제 폴더 구조가 그대로 인식됩니다.

---

## 폴더 구조

```
sap-abap-portfolio/
├── README.md
├── .abapgit.xml                 # abapGit 설정 (PREFIX folder logic)
├── package.devc.xml             # 패키지 메타
├── docs/
│   ├── sap_modules_fi_co.md     # FI/CO 업무 개념 정리
│   └── cloud_abap_rap_notes.md  # Cloud ABAP & RAP 개념 정리
└── src/
    ├── 01_basics/
    ├── 02_internal_tables/
    ├── 03_open_sql/
    ├── 04_selection_screen/
    ├── 05_modularization/
    ├── 06_alv_report/
    └── 08_ddic_cds_rap/
```

각 프로그램은 `*.prog.abap`(소스)과 `*.prog.xml`(abapGit 메타) 한 쌍으로 구성됩니다.

---

## 다음 학습 방향

- ABAP OOP (`CLASS` / `METHOD`) 심화
- RAP 기반 Fiori Elements 앱 개발 (Managed / Unmanaged Scenario)
- ABAP on BTP (ABAP Environment, Steampunk)
