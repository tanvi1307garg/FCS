#!/bin/bash
# Practical 8: Linux CLI - file management, navigation, viewing, command help

# 1. Navigation & inspection
pwd
ls
ls -l
ls -la
cd /tmp && pwd && cd ~

# 2. Directory & file creation
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

# 3. Copy, move, rename
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt
ls -l notes data

# 4. Viewing contents
cat notes/day1.txt
cat -n notes/day1.txt notes/day2_archived.txt
# less /etc/services        # interactive, press 'q' to quit
head -n 5 /etc/passwd
tail -n 5 /etc/passwd

# 5. Command assistance
whatis cp
whatis ls
cp --help
# man mkdir                 # interactive, press 'q' to exit
man -k "directory"

# 6. Safe cleanup (interactive confirmation)
cd ~
rm -i ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
rmdir ~/cli_lab/data
rm -r -i ~/cli_lab
