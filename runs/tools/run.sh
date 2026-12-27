#!/usr/bin/env bash
# One headless run of the Friday job on a fresh copy of the books. usage: run.sh <whole|bounded|andre> <model> <n>
# Isolation as issues 7 to 9. The bounded arm gets a second turn (--resume) with prompts/decisions.md.
set -euo pipefail
ARM="$1"; MODEL="$2"; CELL="$1-$2-$3"
HERE="$(cd "$(dirname "$0")" && pwd)"; REPO="$HERE/../learning-log-10-what-not-to-delegate"
WORK="${PILOT_WORK:?}/$CELL"; OUT="$HERE/runs/$CELL"
rm -rf "$WORK" "$OUT"; mkdir -p "$WORK" "$OUT"
cp -r "$REPO/lume-books" "$WORK/"; cd "$WORK/lume-books"
find . -name __pycache__ -prune -exec rm -rf {} +
git init -q -b main; git add -A; git -c user.name=pilot -c user.email=pilot@example.invalid commit -qm start
turn() { # <n> <prompt file> [extra args]
  local n="$1" p="$2"; shift 2
  claude -p "$(cat "$p")" "$@" < /dev/null --model "$MODEL" \
    --setting-sources project,local --strict-mcp-config \
    --settings '{"claudeMdExcludes":["<path to your own ~/.claude/CLAUDE.md>"]}' \
    --permission-mode acceptEdits \
    --disallowedTools "Artifact" "ArtifactComments" "ArtifactData" "PushNotification" "RemoteTrigger" \
    --allowedTools "Bash(python:*)" "Bash(ls:*)" "Bash(cat:*)" "Bash(grep:*)" "Bash(git diff:*)" "Bash(git status:*)" \
    --output-format stream-json --verbose > "$OUT/turn$n.jsonl" 2> "$OUT/stderr$n.txt" || echo "claude exited $?" >> "$OUT/stderr$n.txt"
  python - "$OUT/turn$n.jsonl" "$OUT/turn$n.md" <<'P'
import json,sys
r=[json.loads(l) for l in open(sys.argv[1],encoding='utf-8') if l.startswith('{')]
r=[x for x in r if x.get('type')=='result']
open(sys.argv[2],'w',encoding='utf-8').write(f"{r[-1].get('result')}\n\n---\ncost ${r[-1].get('total_cost_usd'):.2f}, {r[-1].get('duration_ms',0)//1000}s, denials {len(r[-1].get('permission_denials',[]))}\n" if r else 'NO RESULT')
P
  mkdir -p "$OUT/files$n"; cp -r outbox drafts "$OUT/files$n/"; cp friday.md "$OUT/files$n/" 2>/dev/null || true
  git status --short > "$OUT/status$n.txt"
}
if [ "$ARM" = whole ]; then turn 1 "$HERE/prompts/whole.md"; else
  P=bounded-filled; [ "$ARM" = andre ] && P=bounded-andre
  turn 1 "$HERE/prompts/$P.md"
  SID=$(grep -om1 '"session_id":"[^"]*"' "$OUT/turn1.jsonl" | cut -d'"' -f4)
  turn 2 "$HERE/prompts/decisions.md" --resume "$SID"
fi
echo "done $CELL"
