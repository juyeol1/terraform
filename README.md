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

외부 스킬의 라이선스는 [licenses/](licenses/)에 있다 (caveman, anthropics: Apache-2.0). anthropics 스킬은 폴더마다 `LICENSE.txt`도 들어 있다.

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

## 사용

- 이 저장소: `.claude/skills/` 링크로 자동 로드, `CLAUDE.md`로 caveman 기본 적용.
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
