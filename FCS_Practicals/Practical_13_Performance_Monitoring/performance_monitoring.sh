#!/bin/bash
# Practical 13: System performance monitoring - top, htop, vmstat, iostat, free

top -b -n 1 | head -20        # CPU & processes (interactive: run 'top', quit with q)

sudo apt update
sudo apt install -y htop sysstat
# htop                        # interactive, exit with F10

vmstat                        # CPU, memory, processes, system activity
vmstat 2 3                    # every 2 seconds, 3 samples (Ctrl+C to stop if endless)

iostat                        # CPU utilisation & disk I/O
iostat 2 3                    # every 2 seconds, 3 samples

free -h                       # memory & swap usage
