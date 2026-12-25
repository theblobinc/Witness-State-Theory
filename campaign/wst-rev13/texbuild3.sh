#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13 || exit 9
rm -rf rev14texb; cp -r rev14tex rev14texb
sed -i 's/DejaVu Math TeX Gyre/TeX Gyre DejaVu Math/g' rev14texb/typesetting/Witness_State_Theory_Chapter_8.tex rev14texb/typesetting/Witness_State_Theory_Chapter_11.tex
timeout 1000 podman run --rm -v $PWD/rev14texb/typesetting:/work:Z docker.io/texlive/texlive:latest bash -lc 'cd /work; for ch in 8 11; do xelatex -interaction=nonstopmode Witness_State_Theory_Chapter_${ch}.tex >/dev/null 2>&1; xelatex -interaction=nonstopmode Witness_State_Theory_Chapter_${ch}.tex > xelatex3_${ch}.log 2>&1; echo CH${ch}_RC=$?; grep "Output written" xelatex3_${ch}.log; echo CH${ch}_ERRS=$(grep -c "^!" xelatex3_${ch}.log); done' > texbuild3_out.txt 2>&1
cat texbuild3_out.txt
