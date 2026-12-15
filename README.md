# skills

Claude 스킬 모음집

## 스킬 목록

| 스킬 | 설명 |
|---|---|
| [token-saver](skills/token-saver/SKILL.md) | 토큰 사용량 최소화 작업 규칙 |

## 설치

**Claude Code (전역)**
```bash
git clone https://github.com/juyeol1/skills.git ~/skills
mkdir -p ~/.claude/skills
ln -s ~/skills/skills/token-saver ~/.claude/skills/token-saver
```

**이 저장소에서 작업할 때**: `.claude/skills/`에 링크가 있어 자동으로 로드된다.

**claude.ai**: 스킬 폴더를 zip으로 묶어 Settings → Capabilities → Skills에서 업로드.
