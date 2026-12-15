# skills

Claude 스킬 모음집

## 스킬 목록

| 스킬 | 설명 | 출처 |
|---|---|---|
| [caveman](skills/caveman/SKILL.md) | 간결 응답: 결론 먼저, 군더더기 제거, 기술 정보는 그대로 | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) @ `c5fea1e` |
| [ultracave](skills/ultracave/SKILL.md) | caveman보다 더 압축한 모드 | 〃 |
| [megacave](skills/megacave/SKILL.md) | 한문(文言) 스타일 최대 압축 모드 | 〃 |

외부 스킬의 라이선스는 [licenses/](licenses/)에 있다 (caveman: Apache-2.0).

## 사용

- 이 저장소: `.claude/skills/` 링크로 자동 로드, `CLAUDE.md`로 caveman 기본 적용.
- 끄기: "stop caveman" / "normal mode". 모드 전환: `/ultracave`, `/megacave`.

## 다른 프로젝트에 설치 (Claude Code)

```bash
git clone https://github.com/juyeol1/skills.git ~/skills
mkdir -p ~/.claude/skills
for s in caveman ultracave megacave; do ln -s ~/skills/skills/$s ~/.claude/skills/$s; done
```

훅·상태줄·자동 활성화까지 포함한 원본 플러그인 전체 설치:

```text
/plugin marketplace add JuliusBrussee/caveman
/plugin install caveman@caveman
```
