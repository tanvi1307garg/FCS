#!/bin/bash
# Practical 1(a): Installation, Configuration & Customisation of Linux (Ubuntu on VirtualBox)
# NOTE: The installation itself is done through the VirtualBox GUI.
# The commands below are the post-install configuration / customisation steps
# to be run inside the Ubuntu virtual machine.

# 1. Update package index and upgrade installed packages
sudo apt update && sudo apt upgrade -y

# 2. Install VirtualBox Guest Additions prerequisites (screen scaling, clipboard)
sudo apt install -y build-essential dkms linux-headers-$(uname -r)
# Then: Devices -> Insert Guest Additions CD image -> run the installer

# 3. Verify basic system settings
hostnamectl
lsb_release -a
uname -a
free -h
df -h

# 4. Basic customisation examples
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
timedatectl set-timezone Asia/Kolkata 2>/dev/null || sudo timedatectl set-timezone Asia/Kolkata
