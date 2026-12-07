#!/bin/bash
# Practical 9: GitHub repository - create, link, push, clone, pull
# Prerequisites: Git installed, GitHub account, SSH key or Personal Access Token (PAT).
# Step 0 (web): create an EMPTY repo named 'github-sync-demo' on github.com
# and replace YOUR_USERNAME below with your GitHub username.

GH_USER="YOUR_USERNAME"
REPO="github-sync-demo"

# Create and link local repository
mkdir -p ~/$REPO && cd ~/$REPO
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/$GH_USER/$REPO.git
git remote -v

# Push (use PAT as password when prompted)
git push -u origin main

# Clone to simulate a second machine
cd ~
git clone https://github.com/$GH_USER/$REPO.git cloned_project
cd ~/cloned_project
git log --oneline

# Change in clone and push
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# Pull the update into the primary workspace
cd ~/$REPO
git fetch origin
git pull origin main
cat README.md
git log --oneline
