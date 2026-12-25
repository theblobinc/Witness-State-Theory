#!/bin/bash
cd /datastore2/xavi-wg/math/wst-rev13/rev50pkg
nohup bash run_remed.sh </dev/null >remed_launch.log 2>&1 &
echo LAUNCHED
