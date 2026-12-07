#!/bin/bash
# Compile and run all three process-management demos
for p in fork_demo exec_demo wait_demo; do
    echo "=== $p ==="
    gcc -Wall $p.c -o $p && ./$p
    sleep 1
done
