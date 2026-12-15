#!/usr/bin/env bash
# 스킬 도서관에서 원하는 스킬을 다른 프로젝트로 복사한다.
#   ./install.sh --list                      스킬 목록
#   ./install.sh <프로젝트경로> <스킬>...     <프로젝트>/.claude/skills/ 에 복사
#   ./install.sh --global <스킬>...          ~/.claude/skills/ 에 복사
#   스킬 대신 --all 을 주면 전부 복사
set -euo pipefail
LIB="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

desc() { awk '/^description:/{f=1; sub(/^description:[ >|]*/,""); if($0!="")print; next} f&&/^[a-z_-]+:/{exit} f&&/^---/{exit} f{sub(/^ +/,""); print}' "$1" | tr '\n' ' ' | cut -c1-100; }

if [[ "${1:-}" == "--list" || $# -eq 0 ]]; then
  for d in "$LIB"/*/; do n=$(basename "$d"); printf '%-14s %s\n' "$n" "$(desc "$d/SKILL.md")"; done
  exit 0
fi

[[ $# -lt 2 ]] && { echo "사용법: $0 <프로젝트경로|--global> <스킬...|--all>" >&2; exit 1; }
if [[ "$1" == "--global" ]]; then DEST="$HOME/.claude/skills"; else DEST="$1/.claude/skills"; fi
shift
if [[ "$1" == "--all" ]]; then set -- $(ls "$LIB"); fi

mkdir -p "$DEST"
for s in "$@"; do
  [[ -f "$LIB/$s/SKILL.md" ]] || { echo "없는 스킬: $s" >&2; exit 1; }
  rm -rf "${DEST:?}/$s" && cp -R "$LIB/$s" "$DEST/$s"
  echo "설치: $s -> $DEST/$s"
done
