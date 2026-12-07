#!/bin/bash
# Practical 7: Git basics - init, add, commit, diff, log

# Install Git (Ubuntu/Debian)
sudo apt update && sudo apt install git -y

# One-time configuration
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
git config --global init.defaultBranch main
git config --list

# 1. Repository initialisation
mkdir -p ~/git_demo && cd ~/git_demo
git init

# 2. Untracked files
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status

# 3. Staging
git add README.md
git add .
git status

# 4. Commit
git commit -m "Initial commit: Add README.md and app.js"
git status

# 5. Modify, diff, commit again
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"

# 6. History
git log
git log --oneline
git log --stat
