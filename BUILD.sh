#!/bin/bash

# This file is default build script, where the root files prepared, builded, and generated.
# By default, all in here runs with root prevs, so be careful

# Prepare enviroment
set -euo pipefail

# Check if all prorgams are here
which rm touch mkdir rm find ln git gcc g++ ld lld make sudo curl > /dev/null
found=$( find / \( -name 'libc.so.6' -o -name 'libc-*.so' \) -print -quit 2> /dev/null )
[ -n "$found" ] || { echo "LIBC NOT FOUND!!!" && exit 1 }

# Prepare root
mkdir -p root/
cd root/
mkdir -p usr/{bin,share/helloworld}
ln -s usr/bin/ bin
cd ..

# Build files
gcc src/main.c -o root/usr/bin/helloworld

# Copy files
cp README.md root/usr/share/helloworld

# Compress root
mkdir -p upf/
tar --zstd -cf upf/ROOT.tar.zstd root/
rm -rf root/

# Create final package file
tar -cf helloworld.tar upf/
mv helloworld.tar helloworld-0.0.1-x86_64.upf
