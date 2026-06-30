# 06. ALV 리포트 (ALV Grid)

ALV(ABAP List Viewer) Grid는 데이터를 정렬·필터·합계가 가능한 표 형태로 출력하는
SAP 표준 UI 컴포넌트입니다. 객체지향 방식(`CL_GUI_ALV_GRID`)으로 구현합니다.

## 구성 요소

| 요소 | 클래스 / 구조 | 역할 |
|------|---------------|------|
| 컨테이너 | `CL_GUI_DOCKING_CONTAINER` | ALV를 붙일 화면 영역 |
| 그리드 | `CL_GUI_ALV_GRID` | 실제 표 |
| 필드 카탈로그 | `LVC_T_FCAT` | 컬럼 정의(이름·제목·정렬·아이콘 등) |
| 레이아웃 | `LVC_S_LAYO` | 줄무늬(zebra)·제목·열너비 최적화 등 |

## 이 예제의 포인트 — 신호등(Traffic Light)

탑승률에 따라 상태 컬럼에 🔴🟡🟢 아이콘을 표시합니다.

| 탑승률 | 상태 | 아이콘 상수 |
|--------|------|------------|
| 80% 이상 | 초록 | `icon_green_light` |
| 50~79% | 노랑 | `icon_yellow_light` |
| 50% 미만 | 빨강 | `icon_red_light` |

## 핵심 기법

- **`LVC_FIELDCATALOG_MERGE`**: DDIC 테이블 구조(SFLIGHT)를 읽어 필드 카탈로그를 자동 생성하는 표준 함수.
  자동 생성 후 LIGHT/RATE 같은 커스텀 컬럼만 수동으로 추가합니다.
- **컬럼 한글화**: `LOOP AT gt_fcat ASSIGNING FIELD-SYMBOL(<fs>)`로 원본을 직접 수정해 `coltext`(컬럼 제목)를 한글로 지정.
  `INTO`(복사본)가 아닌 `ASSIGNING`(포인터)을 써야 원본에 반영됩니다.
- **아이콘 컬럼**: 필드 카탈로그에서 `icon = 'X'`로 지정하면 값이 아이콘으로 렌더링됩니다.
  아이콘 상수를 쓰려면 `INCLUDE <icon>.` 선언이 필요합니다.

## 메모

- ALV는 화면(Screen 100)과 PBO(PROCESS BEFORE OUTPUT)/PAI(PROCESS AFTER INPUT) 모듈이 필요합니다.
  화면·PF-STATUS(`S100`)·Titlebar(`T100`)는 SE80/ADT에서 별도로 생성합니다.

> 예제 파일: [`zm_alv_traffic_light.prog.abap`](./zm_alv_traffic_light.prog.abap)
