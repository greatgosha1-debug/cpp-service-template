#!/usr/bin/env sh
set -eu

cmake -S . -B build
cmake --build build --config Release
cd build
ctest -C Release --output-on-failure
