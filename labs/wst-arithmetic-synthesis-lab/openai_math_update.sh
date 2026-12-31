#!/bin/bash
# openai/math clone updater (Hugh, Dec 31, 2026): daily fetch + fast-forward only.
# Never commits, never forces; a non-fast-forward state is logged and left alone.
set -u
REPO=/datastore2/xavi-wg/math/Witness-State-Theory/corpus/openai-math
LOG=/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/openai-math-update.log
exec 9>/tmp/openai-math-update.lock
flock -n 9 || { echo "$(date -Is) SKIPPED lock-held" >> "$LOG"; exit 0; }
cd "$REPO" || { echo "$(date -Is) FAIL no-repo-dir" >> "$LOG"; exit 1; }
before=$(git rev-parse HEAD 2>/dev/null)
if ! git fetch --quiet origin main; then
  echo "$(date -Is) FETCH-FAILED before=$before" >> "$LOG"; exit 1
fi
git merge --ff-only --quiet origin/main; rc=$?
after=$(git rev-parse HEAD 2>/dev/null)
echo "$(date -Is) before=$before after=$after merge_rc=$rc" >> "$LOG"
exit $rc
