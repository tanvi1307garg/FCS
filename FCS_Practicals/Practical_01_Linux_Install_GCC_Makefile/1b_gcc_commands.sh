#!/bin/bash
# Practical 1(b): GCC basics - verify, compile in stages, execute
gcc --version                     # verify GCC installation
# sudo apt update && sudo apt install build-essential   # if not installed

gcc -E 1b_hello.c -o hello.i      # 1. Preprocessing  -> hello.i
gcc -S 1b_hello.c -o hello.s      # 2. Compilation    -> hello.s (assembly)
gcc -c 1b_hello.c -o hello.o      # 3. Assembly       -> hello.o (object file)
gcc hello.o -o hello              # 4. Linking        -> hello (executable)
gcc -Wall 1b_hello.c -o hello     # single step with all warnings enabled
./hello                           # execute
echo "Exit code: $?"              # check process exit code
