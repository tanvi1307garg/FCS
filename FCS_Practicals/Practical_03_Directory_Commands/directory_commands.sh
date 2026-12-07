#!/bin/bash
# Practical 3: Directory-oriented commands - pwd, cd, mkdir, rmdir

# pwd: logical vs physical path
mkdir -p /tmp/real_dir && ln -sfn /tmp/real_dir ~/link_dir
cd ~/link_dir
pwd -L          # logical path (shows the symbolic link)
pwd -P          # physical path (resolved)

# cd shortcuts
cd ~            # home directory
cd ..           # parent directory
cd -            # previous directory
cd /            # root directory

# mkdir: nested creation, permissions, verbose
cd ~
mkdir -pv -m 755 app/build/logs/2026

# rmdir: remove empty directory trees
mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested

# cleanup
rmdir -pv app/build/logs/2026
rm -f ~/link_dir && rmdir /tmp/real_dir
