#!/usr/bin/env bash
set -e
REPO="critoncaterina/ramiehaze"
LIB="sacred-angle.a"
URL="https://github.com/${REPO}/releases/download/bright-comet-bright-garden/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
