#!/bin/bash
# Public dependency phase only, no proof or publication.
set -euo pipefail
export GIT_TERMINAL_PROMPT=0
FC=9097e2f90e66d2f6244209cb1c07f7120d17ec53
TOOLCHAIN=leanprover/lean4:v4.33.1
cd /work/client/.oma/formal-conjectures
test "$(git rev-parse HEAD)" = "$FC"
test -z "$(git status --porcelain --untracked-files=no)"
test "$(cat lean-toolchain)" = "$TOOLCHAIN"
elan toolchain install "$TOOLCHAIN"
elan default "$TOOLCHAIN"
lean --version | grep -F 'version 4.33.1'
lake exe cache get
test -z "$(git status --porcelain --untracked-files=no)"
