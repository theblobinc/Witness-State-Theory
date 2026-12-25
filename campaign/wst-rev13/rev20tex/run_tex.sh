#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r20tex*.bin > tex20.tar.gz
echo SHA=$(sha256sum tex20.tar.gz | cut -c1-16)
rm -rf rev20tex && mkdir rev20tex && tar xzf tex20.tar.gz -C rev20tex
cd rev20tex
podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
