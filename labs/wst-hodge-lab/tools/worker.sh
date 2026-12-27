#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p results
exec flock -n results/worker.lock nice -n 10 python3 src/run.py
