# CLAUDE.md

## 이 저장소의 역할: 스킬 도서관

유용한 Claude 스킬을 모으고, 정리하고, 기록한다.
사용자는 다른 프로젝트에서 필요한 스킬만 골라 가져간다 (`install.sh`).

구조:
- 도서관 `skills/<스킬>/` — 스킬 원본, 한 벌만 보관.
- 에이전트 프로필 `agents/<에이전트>.txt` — 그 에이전트가 요청한 스킬 목록. 첫 줄 `# 설명`, 이후 한 줄에 스킬 하나.
- 출력 `install.sh <대상> @<에이전트>` — 프로필의 스킬을 대상 프로젝트 `.claude/skills/`로 복사하고 `.library.lock`에 기록.
  출력물은 이 저장소에 커밋하지 않는다.

## 응답 방식

세션 시작부터 `caveman` 스킬(skills/caveman/SKILL.md) 규칙으로 응답한다.

## 정형 요청 (docs/guide.md)

- "도서관 현황": 분류별 보유 스킬 수, 빈 분류, 프로필 목록, 최근 커밋 5개를 표로.
- "업데이트 확인": README 출처 커밋과 원본 저장소 최신 커밋 비교 (`git ls-remote <url> HEAD`). 바뀐 출처만 보고, 갱신은 승인 후.

## 후보 찾기 (관리인 절차)

1. 1차 출처: [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code) README.
   `curl -fsSL https://raw.githubusercontent.com/hesreallyhim/awesome-claude-code/HEAD/README.md` 로 받아
   docs/categories.md 의 빈 분류에 맞는 섹션만 grep 해서 본다 (전체 읽기 금지, 900줄+).
   주요 섹션: Skills, Agent Orchestration, Security, Memory & Context Persistence, Design & UI/UX, Writing & Prose Quality, Infrastructure & DevOps, Testing, Linting.
2. 2차: GitHub 검색 (`gh api search/repositories`, 별점순), 공식 anthropics 저장소.
3. 후보마다 별점·최근 업데이트·라이선스 확인 후 사용자에게 제시. (`gh api repos/...` 는 이 환경에서 막힘 → `search/repositories -f q="repo:a/b repo:c/d"` 로 한 번에 조회) 목록 항목 중 스킬이 아닌 것(앱, 훅, 상태줄 등)은 제외.

## 스킬 추가 규칙

1. 위치: `skills/<이름>/SKILL.md` (+ 선택: `scripts/`, `references/`, `assets/`).
   폴더 이름 = 프런트매터 `name`. 한 스킬은 폴더 하나로 자기완결 — 저장소의 다른 파일에 의존 금지.
2. 외부 스킬: 내용을 먼저 전부 읽고 확인 후 복사. 원본 저장소·커밋을 README에 기록.
   라이선스·NOTICE는 `licenses/<출처>/`에 보관.
3. 이 저장소 세션에서 쓸 스킬만 `.claude/skills/<이름>` → `../../skills/<이름>` 링크 추가. 링크한 스킬 설명은 매 세션 토큰을 쓰므로 최소로.
4. README 스킬 목록 표에 한 줄 추가: 이름, 분류, 설명, 출처. 분류 값은 docs/categories.md 의 분류 이름을 쓴다.
5. 라이선스가 복사·재배포를 허락하지 않으면(All Rights Reserved 등) 보관하지 않고 README 참고 자료에 링크만.
6. 훅·에이전트·외부 런타임이 필요해 단독으로 안 도는 스킬은 넣지 않거나, README에 요구사항 명시.

## 에이전트 프로필 규칙

- 사용자가 "에이전트 X에 스킬 Y 필요"라고 하면 `agents/X.txt`에 추가 (없으면 생성). 스킬이 도서관에 없으면 먼저 도서관에 추가.
- 프로필 파일 이름: 소문자, 하이픈 (`backend-api.txt`).
- README의 에이전트 프로필 표도 갱신.

## 스킬 수정·삭제

- 외부 스킬 업데이트 시 README의 출처 커밋 갱신.
- 삭제 시 스킬 폴더, `.claude/skills/` 링크, README 행, 안 쓰는 `licenses/` 폴더, 그 스킬을 적은 `agents/*.txt` 줄 함께 제거.
