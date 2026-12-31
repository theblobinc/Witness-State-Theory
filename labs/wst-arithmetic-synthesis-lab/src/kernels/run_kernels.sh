#!/bin/sh
# Build + run the WCAS compiled kernels (Dec 30, 2026).
# Run on prod3 or vm1 (NEVER as heavy compute on prod4). The recurrence
# share is mounted noexec, so binaries are built into a node-local dir.
# Usage:
#   sh run_kernels.sh build          # compile both kernels into $BUILD_DIR
#   sh run_kernels.sh collatz LO HI  # Collatz segment statistic (JSON)
#   sh run_kernels.sh cartan det|minor|principal A|D n [r c|v]
set -e
SRC_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BUILD_DIR=${WCAS_KERNEL_BUILD_DIR:-/tmp/wcas-kernels-build}
mkdir -p "$BUILD_DIR"
build() {
  gcc -O3 -o "$BUILD_DIR/collatz_kernel" "$SRC_DIR/collatz_kernel.c" -lm
  gcc -O3 -o "$BUILD_DIR/cartan_kernel" "$SRC_DIR/cartan_kernel.c"
  echo "built into $BUILD_DIR"
}
case "$1" in
  build) build ;;
  collatz) [ -x "$BUILD_DIR/collatz_kernel" ] || build; exec "$BUILD_DIR/collatz_kernel" "$2" "$3" ;;
  cartan) [ -x "$BUILD_DIR/cartan_kernel" ] || build; shift; exec "$BUILD_DIR/cartan_kernel" "$@" ;;
  *) echo "usage: $0 build | collatz LO HI | cartan det|minor|principal A|D n [r c|v]" >&2; exit 2 ;;
esac
