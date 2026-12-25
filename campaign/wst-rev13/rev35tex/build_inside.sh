#!/bin/bash
cd /work
for n in 8 9 11; do
  f=Witness_State_Theory_Chapter_$n
  sed -i 's/DejaVu Math TeX Gyre/TeX Gyre DejaVu Math/' $f.tex
  xelatex -interaction=nonstopmode -halt-on-error $f.tex > $f.pass1.log 2>&1; r1=$?
  xelatex -interaction=nonstopmode -halt-on-error $f.tex > $f.pass2.log 2>&1; r2=$?
  pages=$(pdfinfo $f.pdf 2>/dev/null | awk '/^Pages/{print $2}')
  errs=$(grep -c '^!' $f.pass2.log)
  echo "CH${n}_RC=$r2 P1=$r1 PAGES=$pages ERRS=$errs SHA=$(sha256sum $f.pdf | cut -c1-16) BYTES=$(stat -c%s $f.pdf)"
done
mkdir -p chunks
for n in 8 9 11; do
  f=Witness_State_Theory_Chapter_$n
  base64 -w 1200 $f.pdf > chunks/${n}.b64
  split -b 1200 -d -a 4 chunks/${n}.b64 chunks/ch${n}_
  echo "CH${n}_NCHUNKS=$(ls chunks/ch${n}_* | wc -l)"
done
echo TEX_DONE
