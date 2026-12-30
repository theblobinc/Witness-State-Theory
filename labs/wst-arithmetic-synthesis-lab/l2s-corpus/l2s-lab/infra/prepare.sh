#!/bin/bash
# Build phase only: public reviewed sources, no WST data, no desk credentials.
set -euo pipefail
export GIT_TERMINAL_PROMPT=0
CLIENT=9356e4118f8ba744ef59f28a282f25b087a11be7
FC=9097e2f90e66d2f6244209cb1c07f7120d17ec53
TOOLCHAIN=leanprover/lean4:v4.33.1
fetch_pin() {
    local dir=$1 url=$2 pin=$3
    git init -q "$dir"
    git -C "$dir" remote add origin "$url"
    git -C "$dir" fetch --depth 1 origin "$pin"
    git -C "$dir" checkout --detach "$pin"
    test "$(git -C "$dir" rev-parse HEAD)" = "$pin"
}
if [[ -d /work/client/.git && -d /work/client/.oma/formal-conjectures/.git ]]; then
    echo "Using staged pin-verified public clones"
    test "$(git -C /work/client rev-parse HEAD)" = "$CLIENT"
    test -z "$(git -C /work/client status --porcelain --untracked-files=no)"
    test "$(git -C /work/client/.oma/formal-conjectures rev-parse HEAD)" = "$FC"
    test -z "$(git -C /work/client/.oma/formal-conjectures status --porcelain --untracked-files=no)"
elif [[ ! -e /work/client ]]; then
    fetch_pin /work/client https://github.com/lefttosolve2/open-math-agents.git "$CLIENT"
    mkdir -p /work/client/.oma
    fetch_pin /work/client/.oma/formal-conjectures https://github.com/google-deepmind/formal-conjectures.git "$FC"
else
    echo "Incomplete public source staging; refusing fallback fetch" >&2
    exit 1
fi
cd /work/client
python3 -c 'import json,sys; assert json.load(open("data/catalog.json"))["meta"]["upstreamCommit"] == sys.argv[1]' "$FC"
git update-ref refs/oma/lint-main "$CLIENT"
test "$(cat .oma/formal-conjectures/lean-toolchain)" = "$TOOLCHAIN"
elan toolchain install "$TOOLCHAIN"
elan default "$TOOLCHAIN"
lean --version | grep -F 'version 4.33.1'
cd .oma/formal-conjectures
lake exe cache get
test -z "$(git status --porcelain --untracked-files=no)"
