# CLAUDE.md

## 이 저장소의 역할: 스킬 도서관

유용한 Claude 스킬을 모으고, 정리하고, 기록한다.
사용자는 다른 프로젝트에서 필요한 스킬만 골라 가져간다 (`install.sh`).

## 응답 방식

세션 시작부터 `caveman` 스킬(skills/caveman/SKILL.md) 규칙으로 응답한다.

## 스킬 추가 규칙

1. 위치: `skills/<이름>/SKILL.md` (+ 선택: `scripts/`, `references/`, `assets/`).
   폴더 이름 = 프런트매터 `name`. 한 스킬은 폴더 하나로 자기완결 — 저장소의 다른 파일에 의존 금지.
2. 외부 스킬: 내용을 먼저 전부 읽고 확인 후 복사. 원본 저장소·커밋을 README에 기록.
   라이선스·NOTICE는 `licenses/<출처>/`에 보관.
3. 이 저장소 세션에서 쓰려면 `.claude/skills/<이름>` → `../../skills/<이름>` 링크 추가.
4. README 스킬 목록 표에 한 줄 추가: 이름, 분류, 설명, 출처.
5. 훅·에이전트·외부 런타임이 필요해 단독으로 안 도는 스킬은 넣지 않거나, README에 요구사항 명시.

## 스킬 수정·삭제

- 외부 스킬 업데이트 시 README의 출처 커밋 갱신.
- 삭제 시 스킬 폴더, `.claude/skills/` 링크, README 행, 안 쓰는 `licenses/` 폴더 함께 제거.
