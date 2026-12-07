#!/bin/bash
# Practical 11: Cloud-based VM (Ubuntu on Google Cloud Compute Engine)
# VM setup (web console): Compute Engine -> VM Instances -> Create Instance
#   Name: cloud-lab-vm | OS: Ubuntu Linux | Machine: small/basic | Network: default
# Then click SSH and run the commands below.

pwd                                      # 1. current directory
ls                                       # 2. list files
mkdir cloudlab                           # 3. create directory
cd cloudlab                              # 4. enter directory
echo "Cloud Computing Lab" > test.txt    # 5. create file
cat test.txt                             # 6. display file (Expected: Cloud Computing Lab)
whoami                                   # 7. current user
free -h                                  # 8. memory usage
df -h                                    # 9. disk space
uname -a                                 # 10. Linux/kernel information
