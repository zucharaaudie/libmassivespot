#!/usr/bin/env bash
set -e
REPO="zucharaaudie/libmassivespot"
LIB="baked-pumice.a"
URL="https://github.com/${REPO}/releases/download/crimson-cedar-cosmic-ember/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
