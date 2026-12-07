#!/bin/bash
# Practical 12: Virtualization - Ubuntu VM on Oracle VirtualBox
# VM setup (VirtualBox GUI): New -> Name: Ubuntu-Lab, Type: Linux, Version: Ubuntu (64-bit)
#   RAM: 2048 MB | Disk: VDI, dynamically allocated, 20 GB | Start -> select Ubuntu ISO.
# Run the commands below inside the Ubuntu-Lab VM terminal.

pwd                                       # 1. current directory
ls                                        # 2. display files
mkdir lab                                 # 3. create directory
cd lab                                    # 4. enter directory
echo "Virtualization Lab" > test.txt      # 5. create file
cat test.txt                              # 6. display (Expected: Virtualization Lab)
uname -a                                  # 7. operating system info
free -h                                   # 8. memory
