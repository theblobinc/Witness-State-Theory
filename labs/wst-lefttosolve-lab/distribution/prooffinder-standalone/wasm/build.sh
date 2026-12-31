#!/bin/sh
# Build prooffinder_core.wasm from the Rust source in this directory.
# Requires: a Rust toolchain (cargo + rustc) with the
# wasm32-unknown-unknown target installed:
#     rustup target add wasm32-unknown-unknown
# The crate has no external dependencies, so the build works offline
# once the target's standard library is present.
set -eu
cd "$(dirname "$0")"
cargo build --target wasm32-unknown-unknown --release
cp target/wasm32-unknown-unknown/release/prooffinder_core.wasm ./prooffinder_core.wasm
ls -l prooffinder_core.wasm
