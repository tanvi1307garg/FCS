#!/bin/bash
# Practical 6: baseline memory inspection commands
free -h            # human-readable memory distribution
vmstat 1 3         # virtual memory activity, 1-second interval, 3 samples

# Inspect a running process (run virt_vs_rss_demo in another terminal first):
#   pmap -x <PID>
#   cat /proc/<PID>/maps
#   grep -E 'VmSize|VmRSS' /proc/<PID>/status
# Trace malloc thresholds:
#   strace -e trace=brk,mmap,munmap ./malloc_threshold_demo
