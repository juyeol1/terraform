# 스킬 수집 카테고리

조사일: 2026-12-15. 도서관에 모을 스킬의 분류와 우선순위.

## 조사 근거

주요 스킬 목록 저장소의 분류와 항목 수 (⭐ = GitHub 스타).

| 출처 | ⭐ | 항목 많은 분류 (항목 수) |
|---|---:|---|
| ComposioHQ/awesome-claude-skills | 81.6k | 앱 자동화 78 · 개발 32 · 크리에이티브 10 · 생산성 9 · 글쓰기 7 · 문서 6 · 비즈니스 6 · 협업 6 · 데이터 5 · 보안 4 |
| BehiSecc/awesome-claude-skills | 10.5k | 개발 57 · 미디어 37 · 유틸·자동화 27 · 데이터 23 · 협업 21 · 글쓰기·리서치 19 · 학습 11 · 보안 10 · 문서 8 · 과학 8 |
| travisvn/awesome-claude-skills | 16.1k | 공식 분류: 문서 · 디자인 · 개발 · 커뮤니케이션 · 스킬 제작 |
| hesreallyhim/awesome-claude-code | 60.0k | 에이전트 오케스트레이션 · 메모리·컨텍스트 · 인프라·DevOps · 보안 · 테스트 · 린트 · 관측(비용) · 디자인 · 글쓰기 |
| anthropics/skills (공식) | — | docx · pdf · pptx · xlsx 등 문서 처리 + 예제 |

공통 결론: **개발 도구가 압도적 1위**, 그다음 데이터·글쓰기·협업·문서. 앱 자동화는 항목은 많지만 대부분 외부 서비스(Composio 등) 연결이 필요하다.

## 카테고리 (우선순위순)

`분류` 열은 README 스킬 목록 표의 `분류` 값으로 쓴다. 정확한 보유 현황은 README 스킬 목록이 기준.

### 1순위: 모든 프로젝트 공통

| 분류 | 범위 | 보유 | 후보 출처 (검증 전) |
|---|---|---|---|
| 토큰 절약 | 응답 압축, 읽기 최소화, 컨텍스트 관리 | caveman, ultracave, megacave | JuliusBrussee/caveman 의 caveman-compress, investigate-first |
| 개발 워크플로 | 계획 → 구현 → 검증 절차, TDD, 디버깅·근본원인 추적, 리팩터링 | 14 (superpowers, caveman) | obra/superpowers, caveman 저장소의 surgical-patch·safe-refactor·verify-and-stop |
| 코드 리뷰·품질 | 리뷰 체크리스트, 테스트 작성, 린트 기준 | 8 | caveman-review, obra/superpowers |
| Git·협업 | 커밋 메시지, PR 작성, 체인지로그 | 3 | caveman-commit, ComposioHQ changelog-generator |
| 도서관 | 스킬 찾기·설치·제작 | skill-librarian, skill-creator, writing-skills | anthropics/skills 의 skill-creator |

### 2순위: 프로젝트 유형별

| 분류 | 범위 | 후보 출처 (검증 전) |
|---|---|---|
| 인프라·DevOps | Terraform, AWS, Kubernetes, CI/CD, Docker | abdullahkhawer/devops-skills, zxkane/aws-skills |
| 보안 | 보안 리뷰, 시크릿 점검, 위협 탐지 | jthack/threat-hunting-with-sigma-rules, BehiSecc 목록 보안 분류 |
| 문서 처리 | docx · pdf · pptx · xlsx 생성·편집 | anthropics/skills (공식) |
| 데이터·분석 | CSV 요약, SQL, 시각화 | sanjay3290/ai-skills (postgres), coffeefuelbump/csv-data-summarizer |
| 프런트엔드·디자인 | UI 품질, 디자인 시스템 | Nutlope/hallmark, anthropics/skills frontend-design |
| AI·에이전트 개발 | Claude API·SDK, MCP 서버 제작 | anthropics/skills |

### 3순위: 필요할 때만

| 분류 | 범위 |
|---|---|
| 리서치·지식 | 심층 리서치, 웹 자료 정리, 노트(Obsidian) |
| 글쓰기·커뮤니케이션 | 기술 문서, 회의록 분석, 사내 공지 |
| 에이전트 운영 | 서브에이전트 오케스트레이션, 메모리 유지 |
| 도메인 특화 | 마케팅(coreyhaines31/marketingskills), 게임 개발, 과학·헬스 등 |

### 수집 제외

- **앱 자동화 (CRM·SaaS 연동)**: 대부분 Composio 같은 외부 런타임·MCP 필요. 도서관 규칙 5(단독 동작)에 어긋남. 필요하면 커넥터/MCP로 해결.
- **3,000개+ 대량 묶음 (sickn33/agentic-awesome-skills 등)**: 통째로 들이지 않는다. 설치된 스킬 설명은 매 세션 토큰을 쓰므로 검증한 것만 하나씩.

## 수집 원칙

1. 1순위부터 채운다. 분류당 처음엔 1~3개.
2. 같은 일을 하는 스킬이 여럿이면 하나만 남긴다.
3. 들이기 전 내용 전체 확인 (CLAUDE.md 스킬 추가 규칙).
4. 분류가 차면 에이전트 프로필로 묶는다. 예: `backend.txt` = 토큰 절약 + 개발 워크플로 + 리뷰 + Git, `infra.txt` = 기본 + 인프라·DevOps + 보안.
