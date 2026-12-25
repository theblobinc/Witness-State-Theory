#!/bin/bash
set -e
cd /datastore2/xavi-wg/math/wst-rev13
cat r27tex*.bin > tex27.tar.gz
echo SHA=$(sha256sum tex27.tar.gz | cut -c1-16)
rm -rf rev27tex && mkdir rev27tex && tar xzf tex27.tar.gz -C rev27tex
cd rev27tex
CONTAINERS_CONF_OVERRIDE=/datastore2/xavi-wg/math/wst-rev13/containers-nokeyring.conf podman run --rm -v $PWD:/work:Z texlive/texlive:latest bash /work/build_inside.sh > tex_build_summary.txt 2>&1 || true
cat tex_build_summary.txt
