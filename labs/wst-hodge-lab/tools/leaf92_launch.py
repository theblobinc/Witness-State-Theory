#!/usr/bin/env python3
"""Detached launcher: leaf92_launch.py <logfile> <argv...> — runs argv,
capturing stdout+stderr to <logfile>, and exits immediately."""
import subprocess, sys

log = open(sys.argv[1], "ab", buffering=0)
subprocess.Popen(sys.argv[2:], stdout=log, stderr=subprocess.STDOUT,
                 stdin=subprocess.DEVNULL, start_new_session=True)
print("launched")
