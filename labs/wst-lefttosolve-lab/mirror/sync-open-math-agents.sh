#!/bin/bash
# l2s mirror sync — fast-forward-only pull of lefttosolve2/open-math-agents main.
# Read-only upstream material: never reset, never force, never edit the tree.
set -u
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab"
MIRROR="$LAB/open-math-agents"
LOG="$LAB/mirror/sync.log"
exec 9>"$LAB/mirror/.sync.lock"
flock -n 9 || exit 0
ts() { date -u +%Y-%m-%dT%H:%M:%SZ; }
old="$(git -C "$MIRROR" rev-parse HEAD 2>/dev/null || echo none)"
if ! git -C "$MIRROR" fetch --quiet origin main 2>>"$LOG"; then
  echo "$(ts) FETCH-FAILED old=$old" >>"$LOG"; exit 1
fi
new="$(git -C "$MIRROR" rev-parse origin/main)"
if [ "$old" = "$new" ]; then
  echo "$(ts) no-change head=$new changed=0" >>"$LOG"; exit 0
fi
changed="$(git -C "$MIRROR" diff --name-only "$old" "$new" | wc -l)"
if git -C "$MIRROR" merge --ff-only --quiet "$new" 2>>"$LOG"; then
  echo "$(ts) updated old=$old new=$new changed=$changed" >>"$LOG"
else
  echo "$(ts) FF-FAILED old=$old new=$new changed=$changed (no reset performed)" >>"$LOG"; exit 1
fi
tail -n 2000 "$LOG" >"$LOG.tmp" && mv "$LOG.tmp" "$LOG"
exit 0
