#!/usr/bin/env bash
# 스킬 도서관 -> 프로젝트 출력
#   ./install.sh --list                       스킬 목록
#   ./install.sh --agents                     에이전트 프로필 목록 (agents/*.txt)
#   ./install.sh <대상> @<에이전트>            프로필에 적힌 스킬 출력
#   ./install.sh <대상> <스킬>... | --all      스킬 직접 지정
#   <대상> = 프로젝트 경로(-> <경로>/.claude/skills/) 또는 --global(-> ~/.claude/skills/)
# 출력한 스킬은 <대상>/.claude/skills/.library.lock 에 기록 (스킬, 에이전트, 도서관 커밋)
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB="$ROOT/skills"; AGENTS="$ROOT/agents"

desc() { awk '/^description:/{f=1; sub(/^description:[ >|]*/,""); if($0!="")print; next} f&&/^[a-z_-]+:/{exit} f&&/^---/{exit} f{sub(/^ +/,""); print}' "$1" | tr '\n' ' ' | cut -c1-100; }
profile() { [[ -f "$AGENTS/$1.txt" ]] || { echo "없는 에이전트: $1" >&2; exit 1; }; grep -v '^\s*#' "$AGENTS/$1.txt" | awk 'NF{print $1}'; }

case "${1:-}" in
  ""|--list) for d in "$LIB"/*/; do printf '%-14s %s\n' "$(basename "$d")" "$(desc "$d/SKILL.md")"; done; exit 0 ;;
  --agents)  for f in "$AGENTS"/*.txt; do n=$(basename "$f" .txt)
               printf '%-14s %s\n%-14s   -> %s\n' "$n" "$(sed -n 's/^# *//p' "$f" | head -1)" "" "$(profile "$n" | tr '\n' ' ')"; done; exit 0 ;;
esac

[[ $# -lt 2 ]] && { echo "사용법: $0 <프로젝트경로|--global> <@에이전트|스킬...|--all>" >&2; exit 1; }
if [[ "$1" == "--global" ]]; then DEST="$HOME/.claude/skills"; else DEST="$1/.claude/skills"; fi
shift

AGENT=manual
if [[ "$1" == @* ]]; then AGENT="${1#@}"
  [[ -f "$AGENTS/$AGENT.txt" ]] || { echo "없는 에이전트: $AGENT (./install.sh --agents)" >&2; exit 1; }
  set -- $(profile "$AGENT")
elif [[ "$1" == "--all" ]]; then set -- $(ls "$LIB"); fi
[[ $# -eq 0 ]] && { echo "출력할 스킬 없음" >&2; exit 1; }

for s in "$@"; do [[ -f "$LIB/$s/SKILL.md" ]] || { echo "없는 스킬: $s" >&2; exit 1; }; done

REV=$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo unknown)
LOCK="$DEST/.library.lock"
mkdir -p "$DEST"; touch "$LOCK"
for s in "$@"; do
  rm -rf "${DEST:?}/$s" && cp -R "$LIB/$s" "$DEST/$s"
  grep -v "^$s	" "$LOCK" > "$LOCK.tmp" || true
  printf '%s\t%s\t%s\n' "$s" "$AGENT" "$REV" >> "$LOCK.tmp" && mv "$LOCK.tmp" "$LOCK"
  echo "출력: $s -> $DEST/$s ($AGENT)"
done
