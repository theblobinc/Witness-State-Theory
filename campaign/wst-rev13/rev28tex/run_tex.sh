#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r28tex*.bin > tex28.tar.gz
echo SHA=$(sha256sum tex28.tar.gz | cut -c1-16)
rm -rf rev28tex && mkdir rev28tex && tar xzf tex28.tar.gz -C rev28tex
cd rev28tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
