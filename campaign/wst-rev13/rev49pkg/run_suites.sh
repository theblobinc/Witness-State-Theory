#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev49pkg
nohup bash run_all.sh </dev/null >launch.log 2>&1 &
echo LAUNCHED
