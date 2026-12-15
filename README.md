# skills

Claude 스킬 도서관. 유용한 스킬을 모아 정리하고, 다른 프로젝트로 필요한 것만 가져간다.

## 스킬 목록

| 스킬 | 분류 | 설명 | 출처 |
|---|---|---|---|
| [caveman](skills/caveman/SKILL.md) | 토큰 절약 | 간결 응답: 결론 먼저, 군더더기 제거, 기술 정보는 그대로 | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) @ `c5fea1e` |
| [ultracave](skills/ultracave/SKILL.md) | 토큰 절약 | caveman보다 더 압축한 모드 | 〃 |
| [megacave](skills/megacave/SKILL.md) | 토큰 절약 | 한문(文言) 스타일 최대 압축 모드 | 〃 |
| [skill-librarian](skills/skill-librarian/SKILL.md) | 도서관 | 다른 프로젝트에서 용도에 맞는 스킬을 도서관에서 찾아 설치 | 자체 제작 |

외부 스킬의 라이선스는 [licenses/](licenses/)에 있다 (caveman: Apache-2.0).

수집할 분류와 우선순위: [docs/categories.md](docs/categories.md)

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
