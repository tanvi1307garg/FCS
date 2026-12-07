#!/bin/bash
# Practical 4: Basic and user status commands

# User identity & session management
whoami
id
id -un
who -H
who -b
tty

# Privilege escalation (interactive - run manually)
#   su - <username>
sudo -l
#   sudo -v ; sudo -k

# System telemetry & environment
uname -a
uname -s ; uname -r ; uname -m
uptime
uptime -p
uptime -s
free -h
hostname
hostname -I
date
date +"%Y-%m-%d %H:%M:%S"
date -u
cal
cal -3
cal -y

# Help & navigation aids
man -f ls           # same as: whatis ls
man -k directory    # same as: apropos directory
help cd
history 10

# Terminal control & power management
clear
# reboot            # restarts the system - run manually when needed
