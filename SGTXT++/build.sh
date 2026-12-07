#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

CXX="${CXX:-g++}"

SDL_CFLAGS="$(pkg-config --cflags sdl2 2>/dev/null || true)"
SDL_LIBS="$(pkg-config --libs sdl2 2>/dev/null || echo '-lSDL2')"

"$CXX" -std=c++17 -O2 -Wall -Wextra \
    -o sgtxt sgtxt.cpp \
    $SDL_CFLAGS -I/usr/include/freetype2 \
    $SDL_LIBS -lGL -lfreetype -lm

echo "Built: $(pwd)/sgtxt"
