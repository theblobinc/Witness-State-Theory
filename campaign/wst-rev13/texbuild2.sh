#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13 || exit 9
timeout 1000 podman run --rm -v $PWD/rev14tex/typesetting:/work:Z docker.io/texlive/texlive:latest bash -lc 'mkdir -p /usr/local/share/fonts; ln -sf /usr/local/texlive/2026/texmf-dist/fonts/opentype/public/tex-gyre-math/texgyredejavu-math.otf /usr/local/share/fonts/; fc-cache -f >/dev/null 2>&1; fc-list | grep -i "DejaVu Math"; cd /work; for ch in 8 11; do xelatex -interaction=nonstopmode Witness_State_Theory_Chapter_${ch}.tex >/dev/null 2>&1; xelatex -interaction=nonstopmode Witness_State_Theory_Chapter_${ch}.tex > xelatex2_${ch}.log 2>&1; echo CH${ch}_RC=$?; grep "Output written" xelatex2_${ch}.log; grep -c "^!" xelatex2_${ch}.log; done' > texbuild2_out.txt 2>&1
cat texbuild2_out.txt
