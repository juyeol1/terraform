# 운영 가이드

## 구조 한눈에

```
[관리인]  이 저장소에서 연 Claude Code 세션
   │      기억은 대화가 아니라 저장소 파일에 있다 (CLAUDE.md, README, docs/, agents/)
   │      → 새 세션을 열어도 같은 규칙의 관리인
   ▼
[도서관]  GitHub 저장소 (skills/ 원본, agents/ 프로필)
   ▼
[손님]    다른 프로젝트의 Claude (skill-librarian 스킬로 셀프 대출)
```

## 1. 관리인에게 말하는 법 (이 저장소 세션)

| 하고 싶은 것 | 이렇게 말하기 |
|---|---|
| 분류로 찾기 | "개발 워크플로 스킬 찾아줘" |
| 특정 스킬 넣기 | "<GitHub 주소> 스킬 넣어줘" / 스크린샷 |
| 프로필 만들기 | "backend 에이전트에 caveman, docx 넣어줘" |
| 현황 보기 | "도서관 현황" |
| 업데이트 확인 | "업데이트 확인" |
| 빼기 | "<스킬> 빼줘" |

관리인은 후보 제시 → 사용자 승인 → 추가·커밋·푸시 순서로 일한다.

## 2. 확인하는 곳

| 무엇 | 어디 |
|---|---|
| 보유 스킬·프로필 | GitHub 저장소 첫 화면 README |
| 비어 있는 분류 | docs/categories.md |
| 언제 무엇이 바뀌었나 | GitHub 커밋 기록 |
| 다른 프로젝트에 무엇을 가져갔나 | 그 프로젝트의 `.claude/skills/.library.lock` |

## 3. 다른 프로젝트에서 쓰기 (손님)

최초 1회 (내 컴퓨터):
```bash
git clone https://github.com/juyeol1/skills.git ~/skills
~/skills/install.sh --global skill-librarian
```

이후 아무 프로젝트에서: "~용 스킬 필요" 또는 "@backend 프로필 설치"라고 말하면 된다.
직접 하려면: `~/skills/install.sh . @backend`

## 4. 관리 루틴

- 새 스킬 필요할 때: 관리인 세션에서 요청.
- 한 달에 한 번: "업데이트 확인" — 외부 스킬 원본이 바뀌었는지 점검.
- 손님이 "도서관에 없음"이라고 하면: 그 내용을 관리인 세션에 붙여 넣기.
