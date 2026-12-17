# skills

Claude 스킬 도서관. 유용한 스킬을 모아 정리하고, 다른 프로젝트로 필요한 것만 가져간다.

## 스킬 목록

| 스킬 | 분류 | 설명 | 출처 |
|---|---|---|---|
| [caveman](skills/caveman/SKILL.md) | 토큰 절약 | 간결 응답: 결론 먼저, 군더더기 제거, 기술 정보는 그대로 | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) @ `c5fea1e` |
| [ultracave](skills/ultracave/SKILL.md) | 토큰 절약 | caveman보다 더 압축한 모드 | 〃 |
| [megacave](skills/megacave/SKILL.md) | 토큰 절약 | 한문(文言) 스타일 최대 압축 모드 | 〃 |
| [skill-librarian](skills/skill-librarian/SKILL.md) | 도서관 | 다른 프로젝트에서 용도에 맞는 스킬을 도서관에서 찾아 설치 | 자체 제작 |
| [docx](skills/docx/SKILL.md) | 문서 처리 | Word 문서 생성·편집·분석 | [anthropics/skills](https://github.com/anthropics/skills) @ `c82f95b` |
| [pdf](skills/pdf/SKILL.md) | 문서 처리 | PDF 추출·병합·분할·양식·OCR | 〃 |
| [pptx](skills/pptx/SKILL.md) | 문서 처리 | PowerPoint 생성·편집 | 〃 |
| [xlsx](skills/xlsx/SKILL.md) | 문서 처리 | 스프레드시트 생성·편집·수식 | 〃 |
| [doc-coauthoring](skills/doc-coauthoring/SKILL.md) | 문서 처리 | 문서·제안서·스펙 공동 작성 워크플로 | 〃 |
| [frontend-design](skills/frontend-design/SKILL.md) | 프런트엔드·디자인 | 개성 있는 UI 디자인 방향·타이포그래피 | 〃 |
| [canvas-design](skills/canvas-design/SKILL.md) | 프런트엔드·디자인 | 포스터·아트 PNG/PDF 제작 (폰트 포함) | 〃 |
| [algorithmic-art](skills/algorithmic-art/SKILL.md) | 프런트엔드·디자인 | p5.js 알고리즘 아트 | 〃 |
| [theme-factory](skills/theme-factory/SKILL.md) | 프런트엔드·디자인 | 문서·슬라이드·HTML 테마 10종 적용 | 〃 |
| [brand-guidelines](skills/brand-guidelines/SKILL.md) | 프런트엔드·디자인 | Anthropic 브랜드 색·서체 적용 | 〃 |
| [web-artifacts-builder](skills/web-artifacts-builder/SKILL.md) | 프런트엔드·디자인 | React·Tailwind·shadcn 다중 컴포넌트 HTML 아티팩트 | 〃 |
| [webapp-testing](skills/webapp-testing/SKILL.md) | 코드 리뷰·품질 | Playwright로 로컬 웹앱 테스트·스크린샷 | 〃 |
| [skill-creator](skills/skill-creator/SKILL.md) | 도서관 | 스킬 제작·개선·평가 | 〃 |
| [claude-api](skills/claude-api/SKILL.md) | AI·에이전트 개발 | Claude API·SDK 레퍼런스 (모델, 캐싱, 툴 사용 등) | 〃 |
| [mcp-builder](skills/mcp-builder/SKILL.md) | AI·에이전트 개발 | MCP 서버 제작 가이드 | 〃 |
| [internal-comms](skills/internal-comms/SKILL.md) | 글쓰기·커뮤니케이션 | 사내 공지·보고서 작성 양식 | 〃 |
| [slack-gif-creator](skills/slack-gif-creator/SKILL.md) | 글쓰기·커뮤니케이션 | Slack용 애니메이션 GIF 제작 | 〃 |
| [academy-guide](skills/academy-guide/SKILL.md) | 리서치·지식 | Claude 사용법 질문에 Claude Academy 강의 추천 | 〃 |
| [discernment-nudge](skills/discernment-nudge/SKILL.md) | 리서치·지식 | 답변 후 사실·가정 점검용 후속 질문 2~3개 제시 | 〃 |
| [bro](skills/bro/SKILL.md) | 글쓰기·커뮤니케이션 | `/bro`: 직전 답변(또는 붙여넣은 글)을 쉬운 말로 다시 설명 | [luchasarie/bro-skill](https://github.com/luchasarie/bro-skill) @ `6c08e7e` |
| [thinking-partner](skills/thinking-partner/SKILL.md) | 리서치·지식 | 의논 상대: 가정 반박, 멘탈 모델 150+로 결정·문제 정리 | [mattnowdev/thinking-partner](https://github.com/mattnowdev/thinking-partner) @ `ce95b62` |
| [brainstorming](skills/brainstorming/SKILL.md) | 개발 워크플로 | 구현 전 아이디어를 질문으로 다듬어 설계로 | [obra/superpowers](https://github.com/obra/superpowers) @ `522986d` |
| [writing-plans](skills/writing-plans/SKILL.md) | 개발 워크플로 | 설계를 작은 단위 구현 계획으로 작성 | 〃 |
| [executing-plans](skills/executing-plans/SKILL.md) | 개발 워크플로 | 계획을 단계별로 실행하고 체크포인트에서 검토 | 〃 |
| [subagent-driven-development](skills/subagent-driven-development/SKILL.md) | 개발 워크플로 | 작업마다 서브에이전트로 구현 + 리뷰 | 〃 |
| [dispatching-parallel-agents](skills/dispatching-parallel-agents/SKILL.md) | 개발 워크플로 | 독립 작업 여러 개를 병렬 에이전트로 | 〃 |
| [test-driven-development](skills/test-driven-development/SKILL.md) | 개발 워크플로 | RED-GREEN-REFACTOR TDD | 〃 |
| [systematic-debugging](skills/systematic-debugging/SKILL.md) | 개발 워크플로 | 4단계 근본원인 디버깅 | 〃 |
| [verification-before-completion](skills/verification-before-completion/SKILL.md) | 개발 워크플로 | 완료 선언 전 실제 검증 강제 | 〃 |
| [requesting-code-review](skills/requesting-code-review/SKILL.md) | 코드 리뷰·품질 | 구현 후 리뷰 요청 절차 | 〃 |
| [receiving-code-review](skills/receiving-code-review/SKILL.md) | 코드 리뷰·품질 | 리뷰 피드백을 검증하며 반영 | 〃 |
| [using-git-worktrees](skills/using-git-worktrees/SKILL.md) | Git·협업 | 작업별 격리 worktree | 〃 |
| [finishing-a-development-branch](skills/finishing-a-development-branch/SKILL.md) | Git·협업 | 브랜치 마무리: 머지·PR·정리 선택 | 〃 |
| [writing-skills](skills/writing-skills/SKILL.md) | 도서관 | 스킬 작성·테스트 방법론 | 〃 |
| [caveman-commit](skills/caveman-commit/SKILL.md) | Git·협업 | 짧고 정확한 커밋 메시지 | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) @ `c5fea1e` |
| [caveman-review](skills/caveman-review/SKILL.md) | 코드 리뷰·품질 | 한 줄씩 간결한 코드 리뷰 코멘트 | 〃 |
| [caveman-evidence-review](skills/caveman-evidence-review/SKILL.md) | 코드 리뷰·품질 | 근거 기반 리뷰: 주장마다 증거 확인 | 〃 |
| [investigate-first](skills/investigate-first/SKILL.md) | 개발 워크플로 | 고치기 전에 먼저 조사 | 〃 |
| [surgical-patch](skills/surgical-patch/SKILL.md) | 개발 워크플로 | 최소 범위 수정 | 〃 |
| [safe-refactor](skills/safe-refactor/SKILL.md) | 개발 워크플로 | 동작 보존 리팩터링 | 〃 |
| [verify-and-stop](skills/verify-and-stop/SKILL.md) | 개발 워크플로 | 검증 후 멈추기, 범위 확장 금지 | 〃 |
| [lean-build](skills/lean-build/SKILL.md) | 개발 워크플로 | 필요한 것만 구현 (YAGNI) | 〃 |
| [migration](skills/migration/SKILL.md) | 개발 워크플로 | 안전한 마이그레이션 절차 | 〃 |
| [differential-review](skills/differential-review/SKILL.md) | 보안 | 변경분(diff) 보안 리뷰 | [trailofbits/skills](https://github.com/trailofbits/skills) @ `c8b8821` |
| [sharp-edges](skills/sharp-edges/SKILL.md) | 보안 | 위험한 API·설정 패턴 탐지 | 〃 |
| [supply-chain-risk-auditor](skills/supply-chain-risk-auditor/SKILL.md) | 보안 | 의존성 공급망 위험 점검 | 〃 |
| [semgrep-rule-creator](skills/semgrep-rule-creator/SKILL.md) | 보안 | Semgrep 규칙 작성 | 〃 |
| [property-based-testing](skills/property-based-testing/SKILL.md) | 코드 리뷰·품질 | 속성 기반 테스트 작성 | 〃 |
| [mutation-testing](skills/mutation-testing/SKILL.md) | 코드 리뷰·품질 | 뮤테이션 테스트로 테스트 품질 측정 | 〃 |
| [review-walkthrough](skills/review-walkthrough/SKILL.md) | 코드 리뷰·품질 | 변경 사항 리뷰 워크스루 | 〃 |
| [modern-python](skills/modern-python/SKILL.md) | 도메인 특화 | 현대 Python 도구·관례 (uv, ruff 등) | 〃 |
| [terrashark](skills/terrashark/SKILL.md) | 인프라·DevOps | Terraform/OpenTofu 환각·실수 방지 워크플로 | [LukasNiessen/terrashark](https://github.com/LukasNiessen/terrashark) @ `21f2c18` |
| [aws-cdk-development](skills/aws-cdk-development/SKILL.md) | 인프라·DevOps | AWS CDK 개발 모범 사례 ※AWS MCP 권장 | [zxkane/aws-skills](https://github.com/zxkane/aws-skills) @ `68530c6` |
| [aws-sst-development](skills/aws-sst-development/SKILL.md) | 인프라·DevOps | SST 서버리스 개발 ※AWS MCP 권장 | 〃 |
| [aws-serverless-eda](skills/aws-serverless-eda/SKILL.md) | 인프라·DevOps | AWS 서버리스·이벤트 기반 설계 ※AWS MCP 권장 | 〃 |
| [aws-cost-operations](skills/aws-cost-operations/SKILL.md) | 인프라·DevOps | AWS 비용 분석·최적화 ※AWS MCP 권장 | 〃 |
| [aws-mcp-setup](skills/aws-mcp-setup/SKILL.md) | 인프라·DevOps | 위 AWS 스킬용 MCP 서버 설정 | 〃 |
| [aws-agentic-ai](skills/aws-agentic-ai/SKILL.md) | AI·에이전트 개발 | AWS Bedrock AgentCore 에이전트 개발 ※AWS MCP 권장 | 〃 |

외부 스킬의 라이선스는 [licenses/](licenses/)에 있다. caveman·anthropics: Apache-2.0, superpowers·terrashark·aws-skills·bro-skill·thinking-partner: MIT, trailofbits: CC-BY-SA-4.0 (수정·재배포 시 같은 라이선스 유지).

superpowers 스킬끼리는 서로를 참조한다 (원본의 `superpowers:` 접두사는 제거함). 함께 가져가는 것을 권장. anthropics 스킬은 폴더마다 `LICENSE.txt`도 들어 있다.

## 참고 자료 (스킬로 보관하지 않음)

| 저장소 | ⭐ (12/15) | 내용 | 보관 안 하는 이유 |
|---|---:|---|---|
| [ykdojo/claude-code-tips](https://github.com/ykdojo/claude-code-tips) | 10.4k | Claude Code 팁 45+ 개, 스킬 9개 (handoff, half-clone, review-claudemd, gha 등) | All Rights Reserved: 복사·재배포 불가. 원본에서 직접 설치 |
| [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code) | 60.0k | Claude Code 도구·스킬·훅 큐레이션 목록 | 스킬이 아니라 목록. 수집 후보 찾을 때 참고 |

운영 방법: [docs/guide.md](docs/guide.md) · 수집할 분류와 우선순위: [docs/categories.md](docs/categories.md)

## 에이전트 프로필

`agents/<에이전트>.txt` = 그 에이전트가 가져갈 스킬 목록.

| 에이전트 | 설명 | 스킬 |
|---|---|---|
| [default](agents/default.txt) | 모든 프로젝트 공통 (토큰 절약, 도서관 연결) | caveman, skill-librarian |
| [web](agents/web.txt) | 웹 개발: UI 디자인·구현, 브라우저 테스트, 디버깅, 웹 보안 | caveman, skill-librarian, frontend-design, web-artifacts-builder, theme-factory, webapp-testing, test-driven-development, systematic-debugging, verification-before-completion, sharp-edges |
| [j-project](agents/j-project.txt) | J 프로젝트: 설계·계획, Python 구현, TDD, 보안 검토 | caveman, skill-librarian, brainstorming, writing-plans, executing-plans, subagent-driven-development, test-driven-development, systematic-debugging, verification-before-completion, requesting-code-review, receiving-code-review, modern-python, differential-review, sharp-edges, supply-chain-risk-auditor |

## 사용

- 이 저장소: `.claude/skills/` 링크로 자동 로드 (skill-librarian, bro, thinking-partner).
- caveman: `.claude/settings.json`으로 원본 플러그인 자동 설치 (세션 시작 시 자동 활성화, 서브에이전트에도 적용, `/caveman-stats`). Node 18+ 필요. 플러그인이 안 돌면 `CLAUDE.md` 규칙으로 대체.
- 끄기: "stop caveman" / "normal mode". 모드 전환: `/ultracave`, `/megacave`.

## 다른 프로젝트로 가져가기

**최초 1회 (권장)**: 도서관 안내 스킬을 전역 설치하면, 어느 프로젝트에서든 "~용 스킬 필요"라고 말하면 에이전트가 도서관에서 찾아 설치한다.

```bash
git clone https://github.com/juyeol1/skills.git ~/skills
~/skills/install.sh --global skill-librarian
```

**직접 실행**:

```bash
~/skills/install.sh --list                          # 스킬 목록
~/skills/install.sh --agents                        # 에이전트 프로필 목록
~/skills/install.sh ~/my-project @default           # 프로필대로 출력
~/skills/install.sh ~/my-project caveman ultracave  # 프로젝트에 복사 (.claude/skills/)
~/skills/install.sh --global caveman                # 모든 프로젝트 (~/.claude/skills/)
~/skills/install.sh ~/my-project --all              # 전부
```

출력한 스킬은 대상의 `.claude/skills/.library.lock`에 `스킬 / 에이전트 / 도서관 커밋`으로 기록된다.

훅·상태줄·자동 활성화까지 포함한 원본 플러그인 전체 설치:

```text
/plugin marketplace add JuliusBrussee/caveman
/plugin install caveman@caveman
```
