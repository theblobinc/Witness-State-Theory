#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r29tex*.bin > tex29.tar.gz
echo SHA=$(sha256sum tex29.tar.gz | cut -c1-16)
rm -rf rev29tex && mkdir rev29tex && tar xzf tex29.tar.gz -C rev29tex
cd rev29tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
