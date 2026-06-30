# GitHub & abapGit 가이드

이 레포는 **abapGit 형식**이라, 두 가지 흐름으로 쓸 수 있습니다.
(1) GitHub에 올려 포트폴리오로 공개 · (2) SAP 시스템과 abapGit으로 동기화.

---

## 1. GitHub에 올리기 — GitHub Desktop (권장)

1. [GitHub Desktop](https://desktop.github.com) 설치 후 로그인
2. `File → Add Local Repository` → 압축 푼 `sap-abap-portfolio` 폴더 선택
3. "not a git repository" 경고 → **create a repository** 클릭 → `Create Repository`
4. 좌하단 Summary에 커밋 메시지 입력 → **Commit to main**
5. 상단 **Publish repository** → ⚠️ **"Keep this code private" 체크 해제**(공개) → Publish

> 공개로 올리기 전, 코드/README에 다른 연구회원 실명·학번이 남아있지 않은지 확인하세요.

---

## 2. 커밋 메시지 예시

주제별로 나눠 커밋하면 학습 흐름이 기록으로 남습니다.

```bash
git commit -m "docs: README 작성 (4학기 트랙 + 목차)"
git commit -m "feat(01_basics): 변수/구조체/조건문/반복문 예제"
git commit -m "feat(02_internal_tables): 내부 테이블 CRUD 예제"
git commit -m "feat(03_open_sql): SELECT/JOIN/집계 예제"
git commit -m "feat(04_selection_screen): PARAMETERS/SELECT-OPTIONS 예제"
git commit -m "feat(05_modularization): INCLUDE/FORM/Function 예제"
git commit -m "feat(06_alv_report): 신호등 ALV 예제"
git commit -m "docs(08_ddic_cds): DDIC 및 CDS 3계층 정리"
git commit -m "docs: FI/CO 모듈 개념 노트 추가"
```

---

## 3. (선택) 명령어로 올리기

```bash
cd sap-abap-portfolio
git init
git add .
git commit -m "docs: ABAP 포트폴리오 초기 구성"
git branch -M main
git remote add origin https://github.com/<사용자명>/sap-abap-portfolio.git
git push -u origin main
```

> push 시 비밀번호 자리에는 계정 비번이 아니라 **Personal Access Token(PAT)**을 넣습니다.
> GitHub → Settings → Developer settings → Personal access tokens → 토큰 발급(repo 권한).

---

## 4. SAP 시스템과 abapGit으로 동기화하기

이 레포는 abapGit 직렬화 형식(`*.prog.abap` + `*.prog.xml`, `.abapgit.xml`)을 따릅니다.
SAP 계정이 있을 때 아래처럼 시스템으로 가져올 수 있습니다.

1. ADT(Eclipse) 또는 SAP GUI에서 abapGit 실행
2. **New Online Repository** 클릭
3. **Git Repository URL**: 이 레포 주소 입력
4. **Package**: 가져올 패키지(Z...) 지정
5. **Folder Logic**: `Prefix` (이 레포 설정과 일치)
6. **Pull** → 객체가 시스템에 생성됨 → 활성화(Ctrl+F3)

반대로, 시스템에서 수정한 코드를 GitHub로 올릴 때:

1. abapGit Repository 화면에서 **Stage**
2. 변경 객체 선택 → **Add all and commit**
3. Commit message 작성 → **Commit / Push**
4. 인증 창이 뜨면 Username + **PAT**(비밀번호 대신) 입력

> ⚠️ 학습 시스템 권한(STRUST 등) 제약으로 push가 막힐 수 있습니다.
> 그 경우 GitHub에서 직접 관리하고, 시스템으로는 Pull만 사용하는 방식도 가능합니다.

---

## 파일 구성 참고

| 파일 | 역할 |
|------|------|
| `.abapgit.xml` | abapGit 설정 (시작 폴더 `/src/`, Folder Logic `PREFIX`) |
| `package.devc.xml` | 패키지 설명 메타 |
| `*.prog.abap` | ABAP 소스 코드 |
| `*.prog.xml` | 해당 프로그램의 abapGit 메타(속성) |
| `*.cds` | CDS / Metadata Extension 정의 |

> `*.prog.xml`은 abapGit이 SAP 객체를 복원할 때 쓰는 메타파일입니다.
> 포트폴리오로 코드만 보려면 `*.prog.abap`과 각 폴더 `README.md`를 참고하세요.
