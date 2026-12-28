#!/bin/bash

# This file is default build script, where the root files prepared, builded, and generated.
# By default, all in here runs with root prevs, so be careful

# Prepare root
mkdir -p root/usr/{bin,share/helloworld}
ln -s usr/bin/ root/bin

# Build files
gcc src/helloworld -o root/usr/bin/helloworld

# Compress root
mkdir -p upf/
tar --zstd -cf upf/ROOT.tar.zstd root/
